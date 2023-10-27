From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Fri, 27 Oct 2023 09:27:40 +0000
Message-ID: <132646.c1782594859@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1782594859
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue on my system (or a closely related one).

The exact conditions to trigger this issue seem to be:
- use `systemd-resolved` and `nsncd`
- have `networking.enableIPv6 = true`

`hostname --short` returns my actual (short) hostname, `hostname --fqdn` always returns `localhost` for me.

If I stop `systemd-resolved`, stop `nscd` or remove the line `::1 localhost` from `/etc/hosts`, the correct FQDN is returned.

relevant `systemd-resolved` logs for the error case
<pre>
varlink-28: New incoming message: {"method":"io.systemd.Resolve.ResolveHostname","parameters":{"name":"$hostname","family":10,"flags":0}}
Looking up RR for $hostname IN AAAA.
Following CNAME/DNAME $hostname → localhost.
varlink-28: Sending message: {"parameters":{"addresses":[{"family":10,"address":[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1]}],"name":"localhost","flags":786945}}
</pre>

relevant `systemd-resolved` logs when IPv6 is disabled
<pre>
varlink-28: New incoming message: {"method":"io.systemd.Resolve.ResolveHostname","parameters":{"name":"$hostname","family":10,"flags":0}}
Looking up RR for $hostname IN AAAA.
varlink-28: Sending message: {"error":"io.systemd.Resolve.NoSuchResourceRecord","parameters":{}}
varlink-28: New incoming message: {"method":"io.systemd.Resolve.ResolveHostname","parameters":{"name":"$hostnamefamily":2,"flags":0}}
Looking up RR for $hostname IN A.
Following CNAME/DNAME $hostname → $fqdn.
varlink-28: Sending message: {"parameters":{"addresses":[{"family":2,"address":[127,0,0,2]}],"name":"$fqdn,"flags":786945}}
</pre>

When the `nscd` service is stopped, no DNS query is logged by `systemd-resolved`. This looks like `nsncd` first tries to resolve the short hostname over IPv6 only and `systemd-resolved` rewrites this to `localhost` because all three entries for `localhost`, the short hostname and the FQDN are mapped to the same IPv6 address `::1` in `/etc/hosts`.

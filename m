From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfirewalled Elixir services potentially vulnerable to RCE due to surprising shell scripts
Date: Fri, 16 Jul 2021 09:56:48 +0000
Message-ID: <130244.c881326971@nixpkgs.nixlore.dev>
In-Reply-To: <130244@nixpkgs.nixlore.dev>
References: <130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130244#issuecomment-881326971
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is essentially a nix problem (because we delete the RELEASE_COOKIE), it makes sense to me to solve it here in nixpkgs.

I just want to highlight that this isn't a nixpkgs-specific problem. Any packaging system has it (e.g. Debian, Ubuntu, binary releases, etc.), because passwords that need to be per-user cannot be packaged.

> Adding a LISTEN_IP is a little less transparent.

@happysalada There's a bit of confusion: The `LISTEN_IP` I'm adding is for the Plausible HTTP web server. It has nothing to do with the Erlang platform ports, and is not controlled by their settings.

(It just happens to be that that port also belongs to the `beam` binary when listed in e.g. `netstat`.)

> How about using RELEASE_DISTRIBUTION and defaulting to `none`. It seems to me the "clearer" way to disable the distributed functionality

That's a great idea for full disabling. Because with that, the distribution daemons don't have any ports listening on any interfaces in the first place. However, we likely still want to provide the `erlang.vmListenAddress` and `erlang.epmdListenAddress` settings for people who do want to run distributed Erlang, but in a secure fashion (e.g. making it listen only on VPN interfaces such as of `wireguard` or `tinc`, or on internal network interfaces.

I've verified the effect of `RELEASE_DISTRIBUTION`. In the below, `8000` is the Plausible HTTP web server port:

**Default:**

```
# netstat -antp | grep -E 'beam|epmd' | grep LISTEN   
tcp        0      0 0.0.0.0:8000            0.0.0.0:*               LISTEN      304017/beam.smp
tcp        0      0 0.0.0.0:44841           0.0.0.0:*               LISTEN      304017/beam.smp
tcp        0      0 0.0.0.0:4369            0.0.0.0:*               LISTEN      304056/epmd
tcp6       0      0 :::4369                 :::*                    LISTEN      304056/epmd
```

**With `inet_dist_use_interface` and `ERL_EPMD_ADDRESS` set:**

```
# netstat -antp | grep LISTEN | grep -E 'beam|epmd'   
tcp        0      0 0.0.0.0:8000            0.0.0.0:*               LISTEN      303384/beam.smp
tcp        0      0 127.0.0.1:40777         0.0.0.0:*               LISTEN      303384/beam.smp
tcp        0      0 127.0.0.1:4369          0.0.0.0:*               LISTEN      303423/epmd
tcp6       0      0 ::1:4369                :::*                    LISTEN      303423/epmd
```

**With `RELEASE_DISTRIBUTION=none`:**

```
# netstat -antp | grep -E 'beam|epmd' | grep LISTEN 
tcp        0      0 0.0.0.0:8000            0.0.0.0:*               LISTEN      304624/beam.smp
```

I have implemented your idea for plausible in commit https://github.com/NixOS/nixpkgs/pull/130297/commits/533a870620b32ef14400f3e07626bc19b3dcb1af.

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Tue, 06 Oct 2020 15:02:40 +0000
Message-ID: <94011.c704332106@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-704332106
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've confirmed this works and fixes the concerns from the Kerberos / perl side:

```
  boot.kernel.sysctl."kernel.hostname" = "${config.networking.hostName}.${config.networking.domain}";
```

I wonder if this snippet should either be in the release notes, or a `networking.hostnameIncludesDomain` option?

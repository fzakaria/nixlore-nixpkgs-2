From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Thu, 27 Apr 2023 08:12:40 +0000
Message-ID: <226693.rc1178782797@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.ae9d65045a67@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.ae9d65045a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178782797
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -235,6 +235,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - To enable the HTTP3 (QUIC) protocol for a nginx virtual host, set the `quic` attribute on it to true, e.g. `services.nginx.virtualHosts.<name>.quic = true;`.
> 
> +- In `services.fail2ban` changed bantime-increment options and default values changed. Now either `bantime-increment.formula` or `bantime-increment.multipliers` must be specified.

```suggestion
- In `services.fail2ban`, `bantime-increment.<name>` options now default to `null` (except `bantime-increment.enable`) and are used to set the corresponding option in `jail.local` only if not `null`. Also, enforce that `bantime-increment.formula` and `bantime-increment.multipliers` are not both specified.
```

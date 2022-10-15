From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: Add `networking.fqdnOrHostName`
Date: Sat, 15 Oct 2022 08:51:24 +0000
Message-ID: <194759.c1279698424@nixpkgs.nixlore.dev>
In-Reply-To: <194759@nixpkgs.nixlore.dev>
References: <194759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194759#issuecomment-1279698424
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how we can use it, because `networking.fqdn` must be set

```
      default = if (cfg.hostName != "" && cfg.domain != null)
        then "${cfg.hostName}.${cfg.domain}"
        else throw ''
          The FQDN is required but cannot be determined. Please make sure that
          both networking.hostName and networking.domain are set properly.
        '';
```

in which case do you have a hostname but not a fqdn without getting the error above?

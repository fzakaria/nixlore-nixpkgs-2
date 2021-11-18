From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 18 Nov 2021 13:15:39 +0000
Message-ID: <141650.c972855830@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-972855830
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very odd...

```
λ cat tmp.sh
#!/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-p8/bin/bash -e
exec /nix/store/485dqwghmvypzcd7nbxz12vcps15c574-agate-3.1.0/bin/agate '--content' "$PWD/content" '--certs' "$PWD/certs" '--addr' '0.0.0.0:1965' '--hostname' 'myhost.ru' ''
λ ls
 certs   content   tmp.sh
λ ./tmp.sh
[2021-11-18T13:14:06Z INFO  agate] Listening on [0.0.0.0:1965]...
^C
```

It might be an access issue. The gemini dynamic user might not have access to the content or certs folders?

---

Edit: maybe try dropping all the security options, if the issue remains we might need to do a more common user and group thing like `sonarr` and most other services https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/sonarr.nix#L64-L75

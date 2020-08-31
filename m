From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Mon, 31 Aug 2020 17:11:40 +0000
Message-ID: <96708.c683911002@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-683911002
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat $(which rl-firefox)
#!/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash
nix-shell -v -I nixpkgs=channel:nixos-unstable -p 'firefox' --run 'rl-firefox_'
$ cat $(which rl-firefox_)
#!/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash
#TODO wrapper instead?
systemd-run --user --scope -p MemoryHigh=8192M firefox "$@"
```

I'm not sure this information is reliable because my system configuration is kind of weird.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.14, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(paprika): `"nixos-19.09.2496.278db005f83, unstable-20.09pre223023.fce7562cf46"`
 - channels(root): `"nixos-19.09pre190978.8d1510abfb5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

However, per `ps` the current binary I'm running is /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox` , so you should be able to fetch that at least.

I'm still running the broken instance, so if there's any debug info I can give you, I can do that. IDK if the problem is persistent.

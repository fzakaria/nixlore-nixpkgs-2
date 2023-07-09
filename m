From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sun, 09 Jul 2023 16:58:05 +0000
Message-ID: <241951.c1627772748@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627772748
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on the pyicu failure. I think the fix works. I had to make `patchShebangs` work correctly in the bootstrap environment, so I can use it with dependencies (like icu) that have scripts. I still want to build on both aarch64-darwin and x86_64-darwin to make sure I did not regress the overall stdenv as well as confirm that pyicu actually builds as well. I expect that to be done later today, then I’ll open a PR with the changes.

```shell
$ nix build /nix/store/l38jggcrfci2gkzqq8mxjyjak37gfrij-icu4c-73.2.drv  # obtained from `nix build .#stdenv --dry-run`
$ head -n 1 result-dev/bin/icu-config
#!/nix/store/znf9b5c859lgz348r200pgi0y9855y1l-bash-5.2-p15/bin/sh
```

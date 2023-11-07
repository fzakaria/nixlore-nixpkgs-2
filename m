From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.15.2 -> 1.17.5
Date: Tue, 07 Nov 2023 00:26:31 +0000
Message-ID: <254708.c1797077838@nixpkgs.nixlore.dev>
In-Reply-To: <254708@nixpkgs.nixlore.dev>
References: <254708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254708#issuecomment-1797077838
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I ran nix-review on the pr's branch which is staging yes.
> 
> And 9 days ago, the Darwin stdenv was broken in staging: (last two lines of output)
> 
> ```
> error: 1 dependencies of derivation '/nix/store/mk53lln76sd7by7rhqqappz1vk6n26h5-stdenv-darwin.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/llashg58ds4464h957wqrx76kdc7i6qi-libheif-1.17.1.drv' failed to build
> ```
> 
> In that case you can review the PR by cherry-picking the commits on master (since the PR is a simple package update and unlikely to interact with other changes in staging).
> 
> Given that breaking changes are currently restricted (#258640), it also needs to be determined whether this update is a breaking change before merging.

I've managed to build it on both `aarch64-darwin` and `x86_64-linux`. cherry-picking onto `nixos-unstable`.

So far I've noticed it breaks `python311Packages.pillow-heif`. So I'd say this is probably a breaking change.

```
error: builder for '/nix/store/ppf6lgn8pwby92agnbxhy3vaj36glrw9-python3.11-pillow-heif-0.13.1.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/pillow_heif/heif.py:554: in _encode_images
       >     ctx_write.save(fp)
       > /build/source/pillow_heif/misc.py:370: in save
       >     data = self.ctx_write.finalize()
       > E   ValueError: heif_writer callback returned a null error text
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/import_error_test.py:8: Skipped
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ========================= 1 skipped, 1 error in 0.49s ==========================
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ppf6lgn8pwby92agnbxhy3vaj36glrw9-python3.11-pillow-heif-0.13.1.drv'.
```

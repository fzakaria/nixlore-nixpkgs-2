From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 21 Nov 2021 18:31:56 +0000
Message-ID: <146905.rc753837468@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc753830726@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc753830726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r753837468
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -1133,12 +1142,14 @@ def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
> [...]
> +        self.failure_modes = []
>          self.machines = [
>              Machine(
>                  start_command=cmd,
>                  keep_vm_state=keep_vm_state,
>                  name=cmd.machine_name,
>                  tmp_dir=tmp_dir,
> +                driver=self,

not sure how much the machine actually *shall* know about this logic.

in the case of your vscodium example, we could have a thread running that monitors if vscodium is running at all. and as soon as it is not, it could throw an exception at the main thread and we would break out of any check we are in in that moment.

```python
    if fail_early():
        raise Exception("action interrupted early")
```

... as you are already throwing an exception in this case, it could simply be an asynchronous one that is thrown from outside. the advantages in my eyes are:

- `machine` does not have to know or bother about early fails, but fails early when receiving the exception: in *any* code path, not only the ones where you added fail_early support.
- our early fail could even happen during blocking calls (in contrast, in the current implementation we have to wait for a return to then re-check the early-fail predicate)
- you can decide how often/how/when your check condition is called and how complicated it is

From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 22 Dec 2021 10:59:17 +0000
Message-ID: <149731.c999482896@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#issuecomment-999482896
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig, @Artturin  Would you mind giving this one a second pass ? I think it matured well enough. At least it builds a lot a lot of things correctly in nix-review.

Attention points:
- I have changed the semantics of runtimeDirs to stop appending `/lib` at the end. It seems more flexible that way. Backward compatibility is preserved in the bash wrapper.
- I do not call patchelf for reading. It may cause some discrepancies with the old behavior but 1. I am confident enough that I replicated the exact same behavior and 2. it actually helped me untangle the exact semantics of the old hook.
- I added a warning when the hook does nothing. Should I make that louder ? Maybe add more empty lines around :-).
- Style, correctness, and error handling. (for example, when NIX_BINTOOLS is unset, you get an ugly error trace:
  ```
    Traceback (most recent call last):
      File "/nix/store/bjj245b9pa7d4n9bdn758ks4m04rp9gg-auto-patchelf.py", line 311, in <module>
        nix_support = Path(os.environ['NIX_BINTOOLS']) / 'nix-support'
      File "/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/lib/python3.9/os.py", line 679, in __getitem__
        raise KeyError(key) from None
    KeyError: 'NIX_BINTOOLS'
   ```
  Also, the phase start header is not printed, because it only occurs after that error. Should we move the header to the wrapper script ?

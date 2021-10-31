From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Add an option to request a pin when unlocking FIDO2 authenticator
Date: Sun, 31 Oct 2021 10:18:10 +0000
Message-ID: <141824.c955672628@nixpkgs.nixlore.dev>
In-Reply-To: <141824@nixpkgs.nixlore.dev>
References: <141824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141824#issuecomment-955672628
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Describe the bug
>
> The NixOS module for LUKS partitions currently uses [this line](https://github.com/NixOS/nixpkgs/blob/61d49535d870c7f777f3b09ead65afec40c8e4a6/nixos/modules/system/boot/luksroot.nix#L434) when unlocking a FIDO2 authenticator. This clearly works for the majority of cases, but unfortunately some authenticators _require_ a separate pin for unlocking (e.g. yubikey 5). Acquiring this pin before unlocking can be as easy as adding the `-P` or `--pin` flag after `fido2luks open`. Therefore I am requesting that this option be added to the module.
> ### Steps To Reproduce
>
>     1. Configure your LUKS partition as outlined in the [NixOS manual ](https://nixos.org/manual/nixos/stable/#sec-luks-file-systems-fido2)(except adding -P after `command` for every `fido2luks [command]` and typing in the appropriate pin).
>
>     2. Reboot and enter the salt value if one has been configured.
>
>     3. Receive the following error:
>
>
> ```
> Authentication Error { cause: FidoError(
> 
> This operating requires a PIN but none was provided.) }
> No FIDO2 key found, falling back to normal open procedure.
> ```
>
> ### Expected behavior
>
> I expect there to be an option to require this pin in my NixOS configuration. Perhaps it could be named something like `boot.initrd.luks.devices.<name>.fido2.requiresPin`?

Hi there. I faced the same problem (and thought of the same solution).
I posted the fix here: https://github.com/peterwilli/nixpkgs/tree/fido2luks-requires-pin

However, I can't get my YubiKey 5 NFC to be recognized at boot. Using `fido2luks` in my running desktop to add a key works fine, for some reason.

I think that maybe it has to do that I had to use the unstable fido2luks to get it recognized in the running desktop. I'll start fiddling with that.

In the meantime, can others chip in and try it out? Also let me know if it's good for making a PR.

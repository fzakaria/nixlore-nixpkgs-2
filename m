From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 19:17:00 +0000
Message-ID: <143981.rc739864583@nixpkgs.nixlore.dev>
In-Reply-To: <143981.rc739812491@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.rc739812491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r739864583
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -147,6 +147,11 @@ let
>             + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
>             + optionalString (dev.header != null) " --header=${dev.header}";
>      cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
> +    fifo_tmp_fido_pin = "/dev/temporary_fido_pin";

Hey SuperSandro, thanks for chipping in.

I just read the documentation on mktemp. It seems a little safer with the fact that it creates a random file filename, so it'll be impossible for another app to know where the pin number is being written to.

Also, to answer your question, yes, you probably can, as pin-source can also take regular files.

However, wouldn't mktemp create a file on-disk and not in-memory?

Also, the way I understood fifo queues, once your data (the pin) is out, it's gone. This means there can only be 1 process that reads the pin number. Even if another process will read this fifo file, it'll likely be detected by the user as fido2luks will fire an error then or just keeps waiting for a reply.

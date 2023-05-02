From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Tue, 02 May 2023 20:10:44 +0000
Message-ID: <229035.rc1183004715@nixpkgs.nixlore.dev>
In-Reply-To: <229035.rc1181156774@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.rc1181156774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1183004715
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -318,6 +319,8 @@ class Machine:
>      shell: Optional[socket.socket]
>      serial_thread: Optional[threading.Thread]
>  
> +    tpm: Tpm | None

The Union `|` Operator is newer than `Optional`. It was introduced in Python 3.10 ([PEP 604](https://peps.python.org/pep-0604/)) and I'd wager, nowadays, `Tpm | None` is even more idiomatic than the older `Optional[Tpm]`.

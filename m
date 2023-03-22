From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: accept non-\w* filenames
Date: Wed, 22 Mar 2023 19:20:14 +0000
Message-ID: <222557.rc1145298180@nixpkgs.nixlore.dev>
In-Reply-To: <222557.rc1145223813@nixpkgs.nixlore.dev>
References: <222557@nixpkgs.nixlore.dev> <222557.rc1145223813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222557#discussion_r1145298180
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -737,9 +737,10 @@ def connect(self) -> None:
> [...]
>      def screenshot(self, filename: str) -> None:
> -        word_pattern = re.compile(r"^\w+$")
> -        if word_pattern.match(filename):
> -            filename = os.path.join(self.out_dir, f"{filename}.png")
> +        if "." not in filename:
> +            filename += ".png"
> +        if "/" not in filename:
> +            filename = os.path.join(self.out_dir, filename)

I assume there's a reason it's possible to use a path that isn't in `out_dir`? Like maybe you want to use a different output?  Otherwise there's no reason for the code having been this way to begin with.

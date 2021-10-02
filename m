From: "mkenigs" <mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Sat, 02 Oct 2021 13:17:02 +0000
Message-ID: <126713.rc720678563@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r720678563
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -827,13 +934,14 @@ def process_serial_output() -> None:
>      def cleanup_statedir(self) -> None:
>          if os.path.isdir(self.state_dir):
>              shutil.rmtree(self.state_dir)

rmtree checks if the path is a directory, and if the path is a file, we might as well throw an exception now rather than waiting for something else to fail (eg `mkdir(path)` in `__init__`)
```suggestion
        shutil.rmtree(self.state_dir)
```

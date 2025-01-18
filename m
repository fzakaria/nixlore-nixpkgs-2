From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sat, 18 Jan 2025 13:43:34 +0000
Message-ID: <252838.c2599722973@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599722973
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding Xcode as a dependency to LLDB would prevent it from building in Hydra. It’s generally not a good idea to depend on `darwin.xcode` in nixpkgs. Fortunately, the [CodeLLDB][1] extension for VS Code ships a copy of `debugserver` that can be fetched and used without needing an Xcode installation. I’m working on a PR to add it as a package and add it to the `lldb` wrapper.

[1]: https://github.com/vadimcn/codelldb

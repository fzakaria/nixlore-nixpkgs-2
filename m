From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Sat, 21 Nov 2020 13:20:26 +0000
Message-ID: <102195.c731578663@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-731578663
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After spending hours on experimentation and research, I have concluded that this issue is caused by a deeper bug.

When I start the python shell, I am able to import zlib. Zlib is not packaged by itself. From this I deduct that zlib is built as part of python package. However, it is not propagated. Because of that. packages which depend on the python environment receive just the interpreter, without its built in modules.

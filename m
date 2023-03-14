From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaFlags: should formatCapabilities depend on the order of elements of cudaCapabilities?
Date: Tue, 14 Mar 2023 07:17:44 +0000
Message-ID: <220344.c1467514032@nixpkgs.nixlore.dev>
In-Reply-To: <220344@nixpkgs.nixlore.dev>
References: <220344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220344#issuecomment-1467514032
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alt way: instead of the single list `config.cudaCapabilities :: List String` with optional `config.cudaForwardCompat :: Boolean` we can have separate `config.cudaArchitectures :: List String` and `config.cudaGencodes :: List String`. These would be inputs to `formatCapabilities`. We'd merge the two list into appropriate format strings. For downstream derivations that only expect e.g. platform names (instead of explicit `-arch` and `-gencode` lists) we'd have to drop/"forget" some of the user-provided information


EDIT: For all configurations to be representable we'd probably have to allow/require explicit `sm_`/`compute_` in the arch lists, dropping them in `formatCapabilities` as appropriate? I'm mostly confused and need either to do some reading or be explained by someone familiar with cuda abi

EDIT2: To be clear, I'm just concerned with these two questions: 1) can we represent all "useful" combinations [of nvcc flags]? 2) do we represent every useful combination uniquely, avoiding useless rebuilds?

From: "paulvictor" <paulvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 30 Oct 2024 13:30:36 +0000
Message-ID: <230623.c2447167718@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2447167718
X-GitHub-Login: paulvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @paulvictor Could you explain why you added this snippet to your patchfile? I don't have a `Configure` file in my `src/external/openssl`, it's just `config`. We are using the same dependency version and SHA256 hash too:
> 
> ```diff
> -	cd ${EXTERNAL_OPENSSL} && ./config $(OPENSSL_FLAGS) && ${MAKE} build_libs
> +	cd ${EXTERNAL_OPENSSL} && perl ./Configure $(OPENSSL_FLAGS) && ${MAKE} build_libs
> ```
> 
> Edit: Hm well it must be something going wrong in my unpackPhase. What I have in my source directory for the derivation is different than what I observed when manually downloading and unpacking.
> 
> Edit 2: It was just the patchfile not actually getting applied, had to manually trigger it since patchPhase was being declared.
@V3ntus my bad (hygiene), I had to patch in the unpack phase itself https://gist.github.com/paulvictor/2157232de5f55addb17bb7d517305b8d#file-default-nix-L179

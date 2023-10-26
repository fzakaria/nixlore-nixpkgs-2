From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:39:35 +0000
Message-ID: <258558.rc1372476897@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372476897
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/c2FmZQ.nix b/nixos/tests/c2FmZQ.nix
> @@ -0,0 +1,77 @@
> [...]
> +    machine.succeed("c2FmZQ-client -v 3 download 'shared/Rarest Memes/meme.txt'")
> +    machine.succeed("c2FmZQ-client -v 3 export 'shared/Rarest Memes/meme.txt' .")
> +    msg = machine.succeed("cat meme.txt")
> +    assert "pls do not steal\n" == msg, f"File content is not the same:\n{msg}"
> +
> +    # Test that PWA is served
> +    msg = machine.succeed("curl -sSfL http://localhost:8080")
> +    assert "c2FmZQ" in msg, f"Could not find 'c2FmZQ' in the output:\n{msg}"

I think it would be better to use `with subtest("Download the shared file"):`, etc. to label these logical blocks, instead of inlining comments. That way, you both get the logical blocks, and the test will tell you which logical block if failed in.

Maybe the uppermost ones which don't test the service, rather just set up stuff doesn't need to be marked as subtests. I don't know.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 16:17:02 +0000
Message-ID: <242084.rc1903120984@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903120984
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -25,6 +42,11 @@ import ./make-test-python.nix ({ lib, ... }: {
>      def test_paperless(node):
>        node.wait_for_unit("paperless-consumer.service")
>  
> +      # Double check that our attrset option override works as expected
> +      cmdline = node.succeed("grep 'paperless-manage' $(systemctl cat paperless-exporter | grep ExecStart | cut -f 2 -d=)")
> +      print(f"Exporter command line {cmdline!r}")
> +      assert cmdline.strip() == "./paperless-manage document_exporter /var/lib/paperless/exports --compare-checksums --delete --no-progress-bar --no-thumbnail", "Unexpected exporter command line"

👌

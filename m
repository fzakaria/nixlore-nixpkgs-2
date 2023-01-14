From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandem-aligner: init at unstable-2022-09-17
Date: Sat, 14 Jan 2023 21:21:57 +0000
Message-ID: <206287.rc1070423380@nixpkgs.nixlore.dev>
In-Reply-To: <206287.rc1057910542@nixpkgs.nixlore.dev>
References: <206287@nixpkgs.nixlore.dev> <206287.rc1057910542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206287#discussion_r1070423380
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/tandem-aligner/default.nix b/pkgs/applications/science/biology/tandem-aligner/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $TMPDIR/test_launch
> +    src/projects/tandem_aligner/tandem_aligner \
> +      --first $src/tandem_aligner/test_dataset/first.fasta \
> +      --second $src/tandem_aligner/test_dataset/second.fasta \
> +      -o $TMPDIR/test_launch \
> +      --debug
> +    grep -q "Thank you for using TandemAligner!" $TMPDIR/test_launch/tandem_aligner.log
> +    diff $TMPDIR/test_launch/cigar.txt $src/tandem_aligner/test_dataset/true_cigar.txt

No, the diff is just there to ensure that the test run did produce exactly what is expected, namely the contents of `true_cigar.txt`.

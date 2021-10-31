From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows/format-comment: init
Date: Sun, 31 Oct 2021 11:12:35 +0000
Message-ID: <121379.rc739794729@nixpkgs.nixlore.dev>
In-Reply-To: <121379.patch.37ce32cf3a1f@nixpkgs.nixlore.dev>
References: <121379@nixpkgs.nixlore.dev> <121379.patch.37ce32cf3a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379#discussion_r739794729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/format-comment.yml b/.github/workflows/format-comment.yml
> @@ -0,0 +1,88 @@
> [...]
> +
> +          # https://stackoverflow.com/questions/34257833/git-filter-branch-get-only-changed-files
> +          git show $CURRENT_BASE..$PR_BRANCH --name-status \
> +            | egrep ^[AM] | grep .nix | cut -f2 \
> +            | sort | uniq > /tmp/changed_files
> +
> +          # https://serverfault.com/questions/609886/shell-command-to-filter-out-non-existing-files-in-a-pipe
> +          FILTER_SCRIPT="cat /tmp/changed_files | perl -ne 'chomp(); if (-e \$_) {print \"\$_\\n\"}' | xargs -d '\n' -- nixpkgs-fmt"

null-terminated handling is slightly more robust here:
```suggestion
          FILTER_SCRIPT="perl -ne 'chomp; print \"\$_\\0\" if (-e \$_)' < /tmp/changed_files | xargs -0 nixpkgs-fmt"
```

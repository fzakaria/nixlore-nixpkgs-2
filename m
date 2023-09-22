From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:40:34 +0000
Message-ID: <256099.rc1334268606@nixpkgs.nixlore.dev>
In-Reply-To: <256099.rc1334252722@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev> <256099.rc1334252722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334268606
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
> @@ -0,0 +1,104 @@
> [...]
> +    return subprocess.check_call(["git", "commit", "-m", message, VERSIONS_FILE])
> +
> +
> +def main():
> +    kernel_org = urllib.request.urlopen("https://kernel.org/")
> +    soup = BeautifulSoup(kernel_org.read().decode(), "lxml")
> +    release_table = soup.find(id='releases')
> +    if not release_table or isinstance(release_table, NavigableString):

It assumed certain URLs to exist which is a way weaker assumption than how the entire release table is displayed / structured in HTML (`#releases > tr > td`), so I do think that there's a chance that certain changes in the HTML were not noticed because the URLs the sed looks for stayed the same.

In other words: I do think there's a chance that changes to kernel.org we wouldn't have noticed with the old script may be noticed now.

Or am I missing something?

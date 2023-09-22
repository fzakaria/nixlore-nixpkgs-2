From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:26:14 +0000
Message-ID: <256099.rc1334255084@nixpkgs.nixlore.dev>
In-Reply-To: <256099.rc1334252722@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev> <256099.rc1334252722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334255084
X-GitHub-Login: K900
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

It's been stable for as long as the old update script existed, at least.

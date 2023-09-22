From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:23:49 +0000
Message-ID: <256099.rc1334252722@nixpkgs.nixlore.dev>
In-Reply-To: <256099.patch.662a2c460d73@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev> <256099.patch.662a2c460d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334252722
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

Is the HTML actually stable? I'm wondering if it isn't actually a better option to use e.g. https://www.kernel.org/feeds/kdist.xml (i.e. something with a well-defined format).

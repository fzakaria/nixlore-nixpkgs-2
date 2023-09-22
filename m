From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:43:23 +0000
Message-ID: <256099.c1731278730@nixpkgs.nixlore.dev>
In-Reply-To: <256099@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#issuecomment-1731278730
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right but I don't think it is a big deal because fixing the
script is easier now than trying to extend the old script for our needs.

We go for the XML anyway and we can see what happens.

Le ven. 22 sept. 2023 à 13:40, Maximilian Bosch ***@***.***>
a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/os-specific/linux/kernel/update-mainline.py
> <https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334268606>:
>
> > +        return f"{major}.{minor}"
> +
> +
> +def get_hash(url: str):
> +    return subprocess.check_output(["nix-prefetch-url", url]).decode().strip()
> +
> +
> +def commit(message):
> +    return subprocess.check_call(["git", "commit", "-m", message, VERSIONS_FILE])
> +
> +
> +def main():
> +    kernel_org = urllib.request.urlopen("https://kernel.org/")
> +    soup = BeautifulSoup(kernel_org.read().decode(), "lxml")
> +    release_table = soup.find(id='releases')
> +    if not release_table or isinstance(release_table, NavigableString):
>
> It assumed certain URLs to exist which is a way weaker assumption than how
> the entire release table is displayed / structured in HTML (#releases >
> tr > td), so I do think that there's a chance that certain changes in the
> HTML were not noticed because the URLs the sed looks for stayed the same.
>
> In other words: I do think there's a chance that changes to kernel.org we
> wouldn't have noticed with the old script may be noticed now.
>
> Or am I missing something?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334268606>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRHULY7ZHBPTHZHR2FDX3V2LZANCNFSM6AAAAAA46HGC4Q>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>

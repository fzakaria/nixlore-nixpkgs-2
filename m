From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:26:16 +0000
Message-ID: <256099.c1731259376@nixpkgs.nixlore.dev>
In-Reply-To: <256099@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#issuecomment-1731259376
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually agree with most of the points, let's do a follow up on this.

Le ven. 22 sept. 2023 à 13:24, Maximilian Bosch ***@***.***>
a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/os-specific/linux/kernel/kernels-org.json
> <https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334249047>:
>
> > @@ -0,0 +1,38 @@
> +{
> +    "testing": {
> +        "version": "6.6-rc1",
> +        "hash": "02zh3dnikyhhlas9xccia963d4yqmzq0m4b8s10x8mjng3na45hd"
>
> Even though this is an internal data-structure, I don't like the naming
> here: hash expects either an SRI hash or something in the form of <algo:base{32,64}
> repr>, not a base32 sha256.
>
> I'm fine with either solution, but please call this field sha256 or fix
> the form of the value.
> ------------------------------
>
> In pkgs/os-specific/linux/kernel/update-mainline.py
> <https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334252722>:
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
> Is the HTML actually stable? I'm wondering if it isn't actually a better
> option to use e.g. https://www.kernel.org/feeds/kdist.xml (i.e. something
> with a well-defined format).
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/256099#pullrequestreview-1639757265>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRGBW7R6VIGW55RXIYTX3VYPXANCNFSM6AAAAAA46HGC4Q>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>

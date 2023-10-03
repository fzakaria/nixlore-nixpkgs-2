From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Tue, 03 Oct 2023 12:25:05 +0000
Message-ID: <212930.rc1344015342@nixpkgs.nixlore.dev>
In-Reply-To: <212930.rc1239482689@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.rc1239482689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1344015342
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -163,3 +163,17 @@ or "hg"), `domain` and `fetchSubmodules`.
>  If `fetchSubmodules` is `true`, `fetchFromSourcehut` uses `fetchgit`
>  or `fetchhg` with `fetchSubmodules` or `fetchSubrepos` set to `true`,
>  respectively. Otherwise, the fetcher uses `fetchzip`.
> +
> +## `fetchFromBittorrent` {#fetchfrombittorrent}
> +
> +`fetchFromBittorrent` expects two arguments. `url` which can either be a Magnet URI (Magnet Link) such as `magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c` or a standard HTTP URL pointing to a `.torrent` file such as `https://rtfm.net/warez.torrent`. It can also take a `config` argument which will craft a `settings.json` configuration file and give it to `transmission`, the underlying program that is performing the fetch. The available config options for `transmission` can be found [here](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md#options)

> `https://github.com/edolstra/nix-warez`

That doesn't make it good.

```suggestion
`fetchFromBittorrent` expects two arguments. `url` which can either be a Magnet URI (Magnet Link) such as `magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c` or an HTTP URL pointing to a `.torrent` file. It can also take a `config` argument which will craft a `settings.json` configuration file and give it to `transmission`, the underlying program that is performing the fetch. The available config options for `transmission` can be found [here](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md#options)
```

- Don't need an example URL, and probably it doesn't have to end in `.torrent` anyway? HTTP has `Content-Type` headers, and even without such a header I'm sure the client knows what to do with it. If not, please describe the limitations explicitly as such.

- Haven't heard of non-standard HTTP URLs, so let's remove "standard".

From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: seafile-server-8.0.8: 1 advisory [5.9]
Date: Fri, 18 Feb 2022 15:45:24 +0000
Message-ID: <160710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160710
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=seafile-server&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=seafile-server+in%3Apath&type=Code)

* [ ] [CVE-2021-43820](https://nvd.nist.gov/vuln/detail/CVE-2021-43820) CVSSv3=5.9 (nixos-21.11)

## CVE details

### CVE-2021-43820

Seafile is an open source cloud storage system. A sync token is used in Seafile file syncing protocol to authorize access to library data. To improve performance, the token is cached in memory in seaf-server. Upon receiving a token from sync client or SeaDrive client, the server checks whether the token exist in the cache. However, if the token exists in cache, the server doesn't check whether it's associated with the specific library in the URL. This vulnerability makes it possible to use any valid sync token to access data from any **known** library. Note that the attacker has to first find out the ID of a library which it has no access to. The library ID is a random UUID, which is not possible to be guessed. There are no workarounds for this issue.

-----
Scanned versions: nixos-21.11: 2128d0aa28e.

Cc @greizgh
Cc @schmittlauch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160710

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymusic-dl: init at 3.0.1
Date: Fri, 07 Jan 2022 22:14:17 +0000
Message-ID: <153564.r847036677@nixpkgs.nixlore.dev>
In-Reply-To: <153564@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564#pullrequestreview-847036677
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interface seems to be in Chinese. Personally I don't see an issue in adding tools which are localized but this a limitation.

```bash
...ew/pr-153564-1]$ ./results/python38Packages.pymusic-dl/bin/music-dl -k soul

Searching soul from ... QQ ... KUGOU ... NETEASE ... BAIDU ...
+------+------+-------+--------+---------+-------------------------+---------+
| 序号 | 歌名 | 歌手  | 大小   | 时长    | 专辑                    | 来源    |
+------+------+-------+--------+---------+-------------------------+---------+
| 0    | Soul | soul  | 2.34MB | 0:01:01 | Soul                    | NETEASE |
| 1    | Soul | ZJ    | 8.08MB | 0:03:31 | soul                    | NETEASE |
| 2    | Soul | Vitas | 4.95MB | 0:05:24 | Philosophy of Miracl... | NETEASE |
+------+------+-------+--------+---------+-------------------------+---------+

请输入下载序号，支持形如 0 3-5 8 的格式，输入 N 跳过下载
```

[Localization](https://github.com/0xHJK/music-dl/tree/master/locale) seems to be present in the upstream repo. 

After looking at the source my point of view is that this is a tool not a Python module. Thus should not be in `development/python-modules` but in `tools`/application` (see also previous comment).

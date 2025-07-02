From: "jacekkow" <jacekkow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong NVM checksum for I219-V ethernet controller
Date: Wed, 02 Jul 2025 09:05:57 +0000
Message-ID: <202067.c3027062136@nixpkgs.nixlore.dev>
In-Reply-To: <202067@nixpkgs.nixlore.dev>
References: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067#issuecomment-3027062136
X-GitHub-Login: jacekkow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pca006132 - BTW, the expected changes in the ethtool output are:
```
-0x0000:  XX XX XX XX XX XX 00 08 ff ff 34 20 01 00 68 00
+0x0000:  XX XX XX XX XX XX 01 08 ff ff 34 20 01 00 68 00
                            ^^
```
```
-0x0070:  ff ff ff ff ff ff ff ff ff ff 00 02 ff ff ff ff 
+0x0070:  ff ff ff ff ff ff ff ff ff ff 00 02 ff ff XX XX
                                                    ^^^^^
```

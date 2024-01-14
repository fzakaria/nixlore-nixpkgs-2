From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Steam games require unbundled/hashed ca-certs for TLS handshake
Date: Sun, 14 Jan 2024 02:17:34 +0000
Message-ID: <230575.c1890824872@nixpkgs.nixlore.dev>
In-Reply-To: <230575@nixpkgs.nixlore.dev>
References: <230575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230575#issuecomment-1890824872
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to still be an issue - `strace` excerpt from Drawful 2 seems to indicate the same issue:

```
poll([{fd=25, events=POLLIN}], 1, 0)    = 0 (Timeout)
poll([{fd=43, events=POLLIN}, {fd=44, events=POLLIN}], 2, 0) = 1 ([{fd=44, revents=POLLIN}])
readv(44, [{iov_base="\26\3\3\0P", iov_len=5}], 1) = 5
readv(44, [{iov_base="\2\0\0L\3\3Z[&\f\362\3\235\316;K3\376\\\312\251\373\305\202\3Er\235Z=a\263"..., iov_len=80}], 1) = 80
readv(44, [{iov_base="\26\3\3\20\22", iov_len=5}], 1) = 5
readv(44, [{iov_base="\v\0\20\16\0\20\v\0\6\2550\202\6\2510\202\5\221\240\3\2\1\2\2\t\0\322>\375;\10\n"..., iov_len=4114}], 1) = 4114
stat("/usr/local/ssl/certs/27eb7704.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/etc/ssl/certs/27eb7704.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
futex(0x13d248c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x13d249c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
stat("/usr/local/ssl/certs", 0x7ffd92edd540) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs/cbf06781.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/etc/ssl/certs/cbf06781.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs", 0x7ffd92edd540) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs/f081611a.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/etc/ssl/certs/f081611a.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs", 0x7ffd92edd540) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs/f081611a.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/etc/ssl/certs/f081611a.0", 0x7ffd92edd690) = -1 ENOENT (No such file or directory)
stat("/usr/local/ssl/certs", 0x7ffd92edd540) = -1 ENOENT (No such file or directory)
write(44, "\25\3\3\0\2\0020", 7)        = 7
close(44)                               = 0
```

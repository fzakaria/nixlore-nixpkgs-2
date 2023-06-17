From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 18:34:37 +0000
Message-ID: <222924.c1595826863@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595826863
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace:
```
statx(AT_FDCWD, "../fogti/.config/Element/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0644, stx_size=33, ...}) = 0
openat(AT_FDCWD, ".../fogti/.config/Element/config.json", O_RDONLY|O_CLOEXEC) = 70
statx(70, "", AT_STATX_SYNC_AS_STAT|AT_EMPTY_PATH, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0644, stx_size=33, ...}) = 0
read(70, "{\n  \"show_labs_settings\": true\n}"..., 33) = 33
close(70)                               = 0
```

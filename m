From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 18:58:40 +0000
Message-ID: <222924.c1595831372@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595831372
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant part of the strace output (this time no symlinks): 
```
statx(AT_FDCWD, "/home/agatha/.config/Element/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0600, stx_size=3589, ...}) = 0
openat(AT_FDCWD, "/home/agatha/.config/Element/config.json", O_RDONLY|O_CLOEXEC) = 68
statx(68, "", AT_STATX_SYNC_AS_STAT|AT_EMPTY_PATH, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0600, stx_size=3589, ...}) = 0
read(68, "{\n  \"settingDefaults\": {\n    \"cu"..., 3589) = 3589
close(68)                               = 0
```
the correct `config.json` file does begin with `"settingDefaults": {` but still doesn't affect anything...

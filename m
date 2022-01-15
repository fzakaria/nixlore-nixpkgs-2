From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android MTP issue in KDE: org.kde.kmtpd5: No such file or directory
Date: Sat, 15 Jan 2022 06:24:15 +0000
Message-ID: <151397.c1013623273@nixpkgs.nixlore.dev>
In-Reply-To: <151397@nixpkgs.nixlore.dev>
References: <151397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151397#issuecomment-1013623273
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi I wanted to share this. The executable is not there.
> 
> ![Screenshot_20220114_134929](https://user-images.githubusercontent.com/5085029/149517997-07985249-41c9-479b-9266-01f905aeab08.png)
> 
> ![Screenshot_20220114_134717](https://user-images.githubusercontent.com/5085029/149518017-70770421-d7aa-4553-aea6-cc241953b2b5.png)

I tried to patch the service file to `${kio}/libexec/kiod5` instead of non-existing `${kio-extra}/libexec/kiod5`, but it didn't help. `journalctl` shows the exact same error:
```
Activated service 'org.kde.kmtpd5' failed: Failed to execute program org.kde.kmtpd5: No such file or directory
```

I'd guess `kiod5` may also require some files present in the same directory of itself, or there might be more files need to be patched.

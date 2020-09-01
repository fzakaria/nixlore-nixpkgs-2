From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Tue, 01 Sep 2020 08:16:45 +0000
Message-ID: <96708.c684549717@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-684549717
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess, your home folder permissions are broken in some way (maybe as a result of running a graphical application with `sudo`). Firefox displays "restart required" message as the communication channel doesn't work (it is being used to send a message about matching build IDs).

Try using the following command to find files not owned by you:

```sh
find ~ '!' -user $USER
```

From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 20 Oct 2021 21:20:21 +0000
Message-ID: <142301.c948045461@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-948045461
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this fixes anything 😅
> 
> I cross compiled the bcrypt python library, and then loaded it up on my rpi - but the error still appears - just not when compiling, instead when running.
> 
> See here: https://media.discordapp.net/attachments/570351733780381697/900386597952966696/image0.jpg
> 
> I'll have to do more investigating, but it might be that all these changes achieve nothing...

Update! We can import it when we declare cffi twice! Once in `propagatedNativeBuildInputs` and once in `propagatedNativeInputs` (the latter is where it's currently)

![image](https://user-images.githubusercontent.com/30902201/138173781-8aed9a21-4108-4e0e-8fb4-5390f4c1113e.png)
(This gets cross compiled on my computer thanks to the -j0 🎉 )

I'll go ahead and add it twice in all the modified files and test the 'doesn't work' ones to see if I can fix it there

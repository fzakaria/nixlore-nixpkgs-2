From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Tue, 01 Aug 2023 21:42:40 +0000
Message-ID: <243448.c1661140054@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1661140054
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it today and I don't even get to the ```podhelper``` error. I reverted everything and only applied your patch, however I keep getting the following error (using the same steps as in the original issue):
```console
Automatically signing iOS for device deployment using specified development team in Xcode project: ...
Running Xcode build...                                                  
Xcode build done.                                           12.8s
Failed to build iOS app
Error (Xcode): Target release_unpack_ios failed: Exception: Failed to codesign ...project/build/ios/Release-iphoneos/Flutter.framework/Flutter with
identity ...
```
I think the problem is caused by the fact that the ```Flutter.framework``` directory contains symbolic links to files in the nix store. So when Flutter copies this directory to the build directory without dereferencing the symbolic links, and then tries to sign the ```Flutter``` executable inside, it doesn't have the permissions to modify it, since the file is actually in the nix store (or it tries to modify some other file in that directory, I'm not exactly sure how signing works).

If I try to build without singing ```flutter build ios --no-codesign --simulator``` or if I use ```flutter run``` I get a ```Failed to extract arm64 for ...``` error.

@IanLuo what steps do you use?

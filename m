From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gexiv2:_0.14.0_=E2=86=92_0.14.1?=
Date: Sun, 07 May 2023 11:26:53 +0000
Message-ID: <230503.c1537416444@nixpkgs.nixlore.dev>
In-Reply-To: <230503@nixpkgs.nixlore.dev>
References: <230503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230503#issuecomment-1537416444
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay the darwin build failed as
```
/nix/store/3cxvyxjwbx1150qjp98fi52fxwqdmn9d-exiv2-0.27.6-dev/include/exiv2/value.hpp:54:17: error: no template named 'auto_ptr' in namespace 'std'; did you mean simply 'auto_ptr'?
        typedef std::auto_ptr<Value> AutoPtr;
                ^~~~~
```
Probably because we are now using C++17 :thinking:

Edit: Since there is https://github.com/Exiv2/exiv2/issues/2359, I filed https://gitlab.gnome.org/GNOME/gexiv2/-/issues/73

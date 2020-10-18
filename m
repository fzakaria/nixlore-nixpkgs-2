From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sun, 18 Oct 2020 13:25:35 +0000
Message-ID: <90152.c711167868@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-711167868
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the error is slightly different:

```patch
 % __GLX_VENDOR_LIBRARY_NAME=nvidia glxinfo
 name of display: :0
 X Error of failed request:  BadValue (integer parameter out of range for operation)
   Major opcode of failed request:  150 (GLX)
-  Minor opcode of failed request:  3 (X_GLXCreateContext)
+  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
   Value in failed request:  0x0
   Serial number of failed request:  {varies}
   Current serial number in output stream:  {varies}
```

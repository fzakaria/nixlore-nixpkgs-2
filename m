From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem running Publii AppImage using appimage-run
Date: Sun, 22 Nov 2020 14:47:42 +0000
Message-ID: <104376.c731759181@nixpkgs.nixlore.dev>
In-Reply-To: <104376@nixpkgs.nixlore.dev>
References: <104376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104376#issuecomment-731759181
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appimage-run doesn't come with libsecret, see if adding it helps:

```
appimage-run.override { extraPkgs = p: [ p.gnome3.libsecret ]; }
```

From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scenebuilder: "Could not find or load main class com.oracle.javafx.scenebuilder.app.SceneBuilderApp"
Date: Wed, 21 Jun 2023 07:25:23 +0000
Message-ID: <238902.c1600320018@nixpkgs.nixlore.dev>
In-Reply-To: <238902@nixpkgs.nixlore.dev>
References: <238902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238902#issuecomment-1600320018
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce and have a rough idea what the problem is. It looks like javafx is missing. This used to be part of the jdk (<v8), was then factored out into a separate openjfx dependency in JDK9, but many distributions including nix built jdk versions that manually patched openjfx into openjdk to not have to change the packaging of older javafx applications that expect it to be part of the jdk.
As an additional complication, we cannot just use javafx from maven central because it contains binary libraries linked against e.g. gtk that would have to be patchelfed.

I'll have a look later, let me know if you find out anything in the meantime or if you have any questions.

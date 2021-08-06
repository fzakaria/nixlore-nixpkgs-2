From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isso: javascript files not generated during packaging
Date: Fri, 06 Aug 2021 13:24:48 +0000
Message-ID: <129277.c894258650@nixpkgs.nixlore.dev>
In-Reply-To: <129277@nixpkgs.nixlore.dev>
References: <129277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129277#issuecomment-894258650
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb I was not able to read the contents of `node-composition.nix` but basically, you copy the `package.json` of the project, and you run `node2nix` in a folder with it, so it produces some Nix files which will create the dependency environment for this project.
Then, you link the resulting `node_modules` like I have done.

Another approach would be to have proper lockfiles and use yarn2nix, but that requires `yarn` to be used by the project, or you would have to convert the project to `yarn` yourself.

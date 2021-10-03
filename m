From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sun, 03 Oct 2021 03:36:17 +0000
Message-ID: <139174.c932856470@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#issuecomment-932856470
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for leading you on a bad trail.
I checked again yarn2nix and actually in the postinstall step, all the relevant things are removed.
So anything inside a mkYarnPackage should be inside the preInstall step.

looking at lemmy-ui it seems that they do some processing with webpack on the assets. So we will have to copy the result of the output of the webpack command.
I had forgotten the peculiar structure of the yarn2nix things, but basically everything will be inside the ./deps/lemmy-ui directory. From there webpack outputs its things inside dist.

So all in all the step that needs to be added is
```
preInstall = ''
  cp -R ./deps/lemmy-ui/dist/assets $out/
'';
```
(I'm not 100% sure about the cp command, I want to copy the whole asset folder into $out but I don't remember if it's a -R or -r or if the destination needs a trailing slash or not)

There is another problem after that. We wrap the server.js in a script with node execution. That means that the resulting derivation contains none of our assets. So we also need to remove the last step
all of
```
in
(writeShellScriptBin "lemmy-ui" ''
  ${nodejs}/bin/node ${unwrapped}/libexec/lemmy-ui/node_modules/lemmy-ui/dist/js/server.js
'').overrideAttrs (oldAttrs: {
  passthru = { inherit unwrapped; };
})
```
should be deleted (there is probably a `;` as well to remove somewhere).

It seems to me that it's easier to do the wrapping in the module. (we can just call nodejs/bin/node inside exec start).

let me know if anything doesn't make sense or is too vague.

No rush on any of this of course.

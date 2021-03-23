From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Tue, 23 Mar 2021 10:54:00 +0000
Message-ID: <116749.rc599462573@nixpkgs.nixlore.dev>
In-Reply-To: <116749.patch.c420e650c9d2@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev> <116749.patch.c420e650c9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#discussion_r599462573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -141,6 +141,10 @@ Create a Docker image with many of the store paths being on their own layer to i
>  
>  : Shell commands to run while building the final layer, without access to most of the layer contents. Changes to this layer are "on top" of all the other layers, so can create additional directories and files.
>  
> +`fakeRootCommands` _optional_
> +
> +: Shell commands to run while creating the archive for the final layer in a fakeroot environment. Unlike `extraCommands`, you can run chown to change the owners of the files in the archive, without actually persisting the change to the filesystem. By default all files in the archive will be owned by root.

```suggestion
: Shell commands to run while creating the archive for the final layer in a fakeroot environment. Unlike `extraCommands`, you can run `chown` to change the owners of the files in the archive, changing fakeroot's state instead of the real filesystem. The latter would require privileges that the build user does not have. Static binaries do not interact with the fakeroot environment. By default all files in the archive will be owned by root.
```

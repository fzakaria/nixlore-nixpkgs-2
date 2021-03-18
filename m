From: "vroad" <396351+vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dockerTools.streamLayeredImage: Update documentation
Date: Thu, 18 Mar 2021 14:26:52 +0000
Message-ID: <116749.patch.c420e650c9d2@nixpkgs.nixlore.dev>
In-Reply-To: <116749@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749/commits/c420e650c9d230fe9329f2ec9ad5b4cad5c21f5d
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/builders/images/dockertools.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 99b901e9b862..2573fc272f7d 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -143,7 +143,7 @@ Create a Docker image with many of the store paths being on their own layer to i
 
 `fakeRootCommands` _optional_
 
-: Shell commands to run while creating the archive for the final layer in a fakeroot environment. Unlike `extraCommands`, you can run chown to change the owners of the files in the archive, without actually persisting the change to the filesystem. By default all files in the archive will be owned by root.
+: Shell commands to run while creating the archive for the final layer in a fakeroot environment. Unlike `extraCommands`, you can run `chown` to change the owners of the files in the archive, changing fakeroot's state instead of the real filesystem. The latter would require privileges that the build user does not have. Static binaries do not interact with the fakeroot environment. By default all files in the archive will be owned by root.
 
 ### Behavior of `contents` in the final image {#dockerTools-buildLayeredImage-arg-contents}
 

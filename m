From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arrow-cpp: disable some potentially failing s3fs tests
Date: Fri, 05 Nov 2021 21:27:20 +0000
Message-ID: <144800.patch.14bec5887587@nixpkgs.nixlore.dev>
In-Reply-To: <144800@nixpkgs.nixlore.dev>
References: <144800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144800/commits/14bec588758712d7cc1c951bb0567a7b6d0e3589
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arrow-cpp/default.nix           | 32 +++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index fbf84f34ca5c..2edfdc43f3f4 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -171,11 +171,39 @@ stdenv.mkDerivation rec {
         "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
         "TestCompareKernel.PrimitiveRandomTests"
       ] ++ lib.optionals enableS3 [
+        "S3OptionsTest.FromUri"
+        "S3RegionResolutionTest.NonExistentBucket"
         "S3RegionResolutionTest.PublicBucket"
         "S3RegionResolutionTest.RestrictedBucket"
-        "S3RegionResolutionTest.NonExistentBucket"
-        "S3OptionsTest.FromUri"
         "TestMinioServer.Connect"
+        "TestS3FS.OpenOutputStreamBackgroundWrites"
+        "TestS3FS.OpenOutputStreamDestructorBackgroundWrites"
+        "TestS3FS.OpenOutputStreamDestructorSyncWrite"
+        "TestS3FS.OpenOutputStreamDestructorSyncWrites"
+        "TestS3FS.OpenOutputStreamMetadata"
+        "TestS3FS.OpenOutputStreamSyncWrites"
+        "TestS3FSGeneric.CopyFile"
+        "TestS3FSGeneric.CreateDir"
+        "TestS3FSGeneric.DeleteDir"
+        "TestS3FSGeneric.DeleteDirContents"
+        "TestS3FSGeneric.DeleteFile"
+        "TestS3FSGeneric.DeleteFiles"
+        "TestS3FSGeneric.DeleteRootDirContents"
+        "TestS3FSGeneric.GetFileInfo"
+        "TestS3FSGeneric.GetFileInfoAsync"
+        "TestS3FSGeneric.GetFileInfoGenerator"
+        "TestS3FSGeneric.GetFileInfoSelector"
+        "TestS3FSGeneric.GetFileInfoSelectorWithRecursion"
+        "TestS3FSGeneric.GetFileInfoVector"
+        "TestS3FSGeneric.MoveFile"
+        "TestS3FSGeneric.OpenInputFile"
+        "TestS3FSGeneric.OpenInputFileAsync"
+        "TestS3FSGeneric.OpenInputFileWithFileInfo"
+        "TestS3FSGeneric.OpenInputStream"
+        "TestS3FSGeneric.OpenInputStreamAsync"
+        "TestS3FSGeneric.OpenInputStreamWithFileInfo"
+        "TestS3FSGeneric.OpenOutputStream"
+        "TestS3FSGeneric.SpecialChars"
       ];
     in
     lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";

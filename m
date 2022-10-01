From: "Mrinal Purohit" <github@mrinalpurohit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 400.0.0 -> 404.0.0
Date: Sat, 01 Oct 2022 18:39:55 +0000
Message-ID: <193962.patch.fc15a9638f2e@nixpkgs.nixlore.dev>
In-Reply-To: <193962@nixpkgs.nixlore.dev>
References: <193962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193962/commits/fc15a9638f2e53fe6f09540ec4db64752e58ae4f
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 773 +++++++++++-------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 pkgs/tools/admin/google-cloud-sdk/update.sh   |   2 +-
 3 files changed, 482 insertions(+), 315 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 114f7ac9832e..40332cb9d04e 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20220826172526.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -22,8 +22,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "2022.08.26"
+        "build_number": 20220923141408,
+        "version_string": "2022.09.23"
       }
     },
     {
@@ -56,15 +56,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.4.3"
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "9a11f7c85ffff2fd7ad4946b5c1ea97a1162e687b559244ee21228c8154d90dd",
-        "contents_checksum": "2cd31930d0f1326c8f3e0be44bb9ab3c5335ed38c170090f7105ba7accccb4a1",
-        "size": 19054806,
-        "source": "components/google-cloud-sdk-anthos-auth-darwin-arm-20220729144039.tar.gz",
+        "checksum": "f197d04a40be89731ecd7a653f83900dcc4dcd84e54e0833c529f9f8dfa4395c",
+        "contents_checksum": "fa1d4910c1ce188c5c450d655c5d15e59a146364ec46e3fda0791db76c2edd17",
+        "size": 20108065,
+        "source": "components/google-cloud-sdk-anthos-auth-darwin-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -88,16 +88,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "e04c7143047fd26430e26e3e67fa1768413d8ed1d6e014a0d96c6075559ce3aa",
-        "contents_checksum": "f7b242bfa64f2c78d388ce361a829f6d0bfd53e8f0fabfc6b4b14fa6e3ef4682",
-        "size": 19911349,
-        "source": "components/google-cloud-sdk-anthos-auth-darwin-x86_64-20220729144039.tar.gz",
+        "checksum": "5417a11523868f36d6b7c3199e3029cf9f43c8cb99c57dba016942db4141c939",
+        "contents_checksum": "06a661642cbd20bcb9965c7a4b505d4d72944c48c30b8ada71db7e53c898d505",
+        "size": 21183974,
+        "source": "components/google-cloud-sdk-anthos-auth-darwin-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -121,16 +121,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "030fa3615f5a7833a642047bdf531936c8d8fa827f5dbc44384de1a9e85df254",
-        "contents_checksum": "5119864e84d03d45dc0c00713072a8c34ecf95f18ac4633c938b581dbad86a28",
-        "size": 18716150,
-        "source": "components/google-cloud-sdk-anthos-auth-linux-arm-20220729144039.tar.gz",
+        "checksum": "c9dee264071d169de081880019f2f6fdb14edc22cbd20c19de76bb7cfa196eae",
+        "contents_checksum": "80ae98f1bfd1bd5cce9cddd642a1505d5401908d8890a22afa723490132b4342",
+        "size": 19755666,
+        "source": "components/google-cloud-sdk-anthos-auth-linux-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -154,16 +154,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "b3377c443f135a112ace343bb6ab6c20bf763e29512947f95bb239a381ee9b86",
-        "contents_checksum": "4543d98cd25e05c6bfb9e36d89b7b34a226218e5ce3feee07276377fde8f5967",
-        "size": 20095013,
-        "source": "components/google-cloud-sdk-anthos-auth-linux-x86_64-20220729144039.tar.gz",
+        "checksum": "b5efe7e9cd17f44905186242e663b97734183e14c66daed35553bc59bbf07a3a",
+        "contents_checksum": "57b753ecbde456973bed97af69aa7d1696694c1d30e9756d57658f79689fd925",
+        "size": 21362894,
+        "source": "components/google-cloud-sdk-anthos-auth-linux-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -187,16 +187,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "29c9c078662d94e48a601c2916ca9030e0d81f8f442e3e11a654c90ff0816838",
-        "contents_checksum": "78662933c423257a0aaafd07a1bcbf1eed864015a5e42ffbfb0d4caa30d9b5f0",
-        "size": 20093409,
-        "source": "components/google-cloud-sdk-anthos-auth-windows-x86_64-20220729144039.tar.gz",
+        "checksum": "ab73e4c82e95a7b707f2298906a7a5fb9a2c1fe741c4584ab16e507bcf7b6d5b",
+        "contents_checksum": "38d10a97aa0e5fbf2c927acda1c853c25a2b729615bebd2ac8fce4eb77c2466a",
+        "size": 21470866,
+        "source": "components/google-cloud-sdk-anthos-auth-windows-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -220,8 +220,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
@@ -1020,10 +1020,10 @@
     },
     {
       "data": {
-        "checksum": "e650804080d747f02c46b8b96d7e47aaa1aeed762da10725a558a3c9226f57b4",
-        "contents_checksum": "6c4ec2d67682d146f06aaddaafd1f568b3aacba413f0fd42b83cf41e1c8616ed",
-        "size": 53827944,
-        "source": "components/google-cloud-sdk-app-engine-java-20220819155753.tar.gz",
+        "checksum": "f4aebdd247726881bb16c12d2b33ff09574282653ec6a39c6dfd41508351ed8d",
+        "contents_checksum": "8a2e935650c2dbc309e1f6fa72ec964fb80bfc2f8fa5164916fcce00dbc7eb47",
+        "size": 76738516,
+        "source": "components/google-cloud-sdk-app-engine-java-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1041,8 +1041,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220819155753,
-        "version_string": "1.9.98.1"
+        "build_number": 20220923141408,
+        "version_string": "2.0.8"
       }
     },
     {
@@ -1432,7 +1432,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20220826172526.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1449,8 +1449,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "2022.08.26"
+        "build_number": 20220923141408,
+        "version_string": "2022.09.23"
       }
     },
     {
@@ -1765,10 +1765,10 @@
     },
     {
       "data": {
-        "checksum": "81e8b301e5f04c691ccc32b422bd5b515f58a83c61ffcc02eb0f727368ab74af",
-        "contents_checksum": "de1b4b7eb575cc2af80471030289edae18d4fbdda140df61864c4f85ec97f656",
-        "size": 1649904,
-        "source": "components/google-cloud-sdk-bq-20220826172526.tar.gz",
+        "checksum": "32c61f28a7ca91e20d33e5bb69df23a4e0d845583e77e7d2eaa2fd4443c6d573",
+        "contents_checksum": "f9a4cd505db656f70848c44b3c7198c06543bdcaffe5168b0af2ca868e909750",
+        "size": 1660964,
+        "source": "components/google-cloud-sdk-bq-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1787,16 +1787,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "2.0.75"
+        "build_number": 20220923141408,
+        "version_string": "2.0.78"
       }
     },
     {
       "data": {
-        "checksum": "31be1877239d6dcb9113966dbeea4ff62f2526f0e39a860c34f141a150ef78c5",
-        "contents_checksum": "73f7b6b5d91c4b7ec7cd49116af97ac4e806c983850dadf9ac5b9c5364068d78",
-        "size": 1816,
-        "source": "components/google-cloud-sdk-bq-nix-20220805142045.tar.gz",
+        "checksum": "f1417d278b3814ed9e70fa6af25835a18228a10dca6482a91bf650584463e7d8",
+        "contents_checksum": "c27a1e54bd9a2e2a7005fc771294fadd88850b3f7f69ee9bc239a1468eb0f79b",
+        "size": 1837,
+        "source": "components/google-cloud-sdk-bq-nix-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1821,8 +1821,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2.0.75"
+        "build_number": 20220920185015,
+        "version_string": "2.0.77"
       }
     },
     {
@@ -2818,15 +2818,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.4.3"
+        "version_string": "1.4.5"
       }
     },
     {
       "data": {
-        "checksum": "70917c386da1adc19e650b58285b73e5c0ae487748b926edb68e506f3be27c33",
-        "contents_checksum": "78a0616222d1caca2dae4ccec6f0f030af2c70b49b2369b002bfbe265b6e5399",
-        "size": 28519205,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20220719210002.tar.gz",
+        "checksum": "f2e205c542b4ec2225791878a7fc350b33118b4d42183ca1103f0e392593a8e4",
+        "contents_checksum": "8101181c7cff6d3ffb98d2cc209f151dfc64944470957161129740ca1c9b00e2",
+        "size": 29784440,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2851,8 +2851,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220719210002,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.5"
       }
     },
     {
@@ -3152,15 +3152,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.92.0"
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "e69ad0ad6158e75c1a5e50cbd6e47712ae1333466e98fa0e38360388a7741397",
-        "contents_checksum": "887b9e9f94fb330ce38b71e63563b43a2b3625090ca97df01c395f1a170f1f0b",
-        "size": 58031942,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20220826172526.tar.gz",
+        "checksum": "dd20420980225726c0bb881fdcfb935bf8d25aad84f0bb315e4d5b0ce51cf0fa",
+        "contents_checksum": "8dc4d4419a866c0aaa33fd0d4e0fde885aa926dcf9b8025a580e060b916ca599",
+        "size": 58308273,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3184,16 +3184,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.92.0"
+        "build_number": 20220912133630,
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "9bd57dfb4397c571345f275ade22db8bfbf0c7ce1f0766be04033a8d5108d129",
-        "contents_checksum": "e03b352e55adc4f2e70452569f3513e8661cb309cffd804f670c42c8d11b90e7",
-        "size": 59628145,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20220826172526.tar.gz",
+        "checksum": "541307135cc5c06430cf1368a5a6f9dfe050031aedf1b7e7497362505f81074b",
+        "contents_checksum": "d234dc236ff1c4d88fb4caebd61955df9d3ee5b3db094472dce64f031d646e97",
+        "size": 59915703,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3217,16 +3217,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.92.0"
+        "build_number": 20220912133630,
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "6819e1c06d7cee23dee7f278908a2ade370fd3c862c0c3f975d368e6e4face8d",
-        "contents_checksum": "b4f2a75282db97fd5a04fee33d770588ec86e914bb1ac7ef65cabc33c48b028f",
-        "size": 54427844,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20220826172526.tar.gz",
+        "checksum": "693e9b1fdb2b8958388dca7abc405891d481c5973a5a622da8fa54920114af2c",
+        "contents_checksum": "b29263faa92ec2b3a2780f837c14d991c570914d7a9df10940325fab9e6cbe4d",
+        "size": 54695578,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3250,16 +3250,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.92.0"
+        "build_number": 20220912133630,
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "16fbc19aa9b3b8d8d9ddffc346f6d7ffe7d20d1ea8a6e3f3f9bab43b2d6e0a11",
-        "contents_checksum": "d40df11cbe34f661b57f9743c7c9bef8a43232ea3b37568debe1fdc5a3c4ab51",
-        "size": 59183027,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20220826172526.tar.gz",
+        "checksum": "62babd72829ff1e9c0ee92ee5fcf0052b19780ff028014871ab73d34aeff4021",
+        "contents_checksum": "29127a962616825f78276a0143a3b75239c66d7df4f582aee85b3801e9590a8d",
+        "size": 59462846,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3283,16 +3283,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.92.0"
+        "build_number": 20220912133630,
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "fe8328a8e56d137d50b2db1ddadb5db24fa1b2ce940373556f98d918f2e94f57",
-        "contents_checksum": "1ab0f32fc5cb49579dcd8fa5cdfd525fada6f67817d364a277908c3bac80c963",
-        "size": 59356188,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20220826172526.tar.gz",
+        "checksum": "e2b541bcbbfcdcd359bc828c7d51538cda3ef0fc4f90ad7ca274792b643bd74f",
+        "contents_checksum": "5221ebb5c2a0cc2c8752806c680382f21366c87cda41f5aa0e009da0d73e9bce",
+        "size": 59649780,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3316,19 +3316,20 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.92.0"
+        "build_number": 20220912133630,
+        "version_string": "1.93.0"
       }
     },
     {
       "data": {
-        "checksum": "67ea11d36e9538cab9ca073ba009e4f4d8bdc74e27417b0833ce49042a268b31",
-        "contents_checksum": "513f4f9f2de029c8056b85991065c9cc55a94244d54dab53427ab86d782a22ed",
-        "size": 25728101,
-        "source": "components/google-cloud-sdk-core-20220826172526.tar.gz",
+        "checksum": "9f400edfce1cdaed0c64868bf07c766a37c16586b8c562d1e4998b718779c736",
+        "contents_checksum": "1e78cf08ebac768823adaf54ad0079cc22c75da881f34d09f9fb8f9e81ddcce2",
+        "size": 26095678,
+        "source": "components/google-cloud-sdk-core-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
+        "bundled-python3-unix",
         "core-nix",
         "core-win",
         "gcloud-deps",
@@ -3345,19 +3346,20 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "2022.08.26"
+        "build_number": 20220923141408,
+        "version_string": "2022.09.23"
       }
     },
     {
       "data": {
-        "checksum": "8b588bd281f23c083d797c5144da4f856edf23c86131efbabc8ab389ce740fdc",
-        "contents_checksum": "8f1c24d273122da4020ac2106e439187e5d1d2769c75ccff72359fd4e892746f",
-        "size": 2202,
-        "source": "components/google-cloud-sdk-core-nix-20220805142045.tar.gz",
+        "checksum": "6db75a8f57486ed49afbd2866643bd21e77e08aa7aaf04bd9ee1713acad7b3bf",
+        "contents_checksum": "5ab83e0028ef523ae3eab59b05b6f2f3d340be750385dc66bd1127c75d7a6d4b",
+        "size": 2221,
+        "source": "components/google-cloud-sdk-core-nix-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
+        "bundled-python3-unix",
         "core",
         "gcloud-deps",
         "ssh-tools"
@@ -3380,8 +3382,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2022.08.05"
+        "build_number": 20220920185015,
+        "version_string": "2022.09.20"
       }
     },
     {
@@ -3393,6 +3395,7 @@
         "type": "tar"
       },
       "dependencies": [
+        "bundled-python3-unix",
         "core",
         "gcloud-deps",
         "ssh-tools"
@@ -3449,10 +3452,10 @@
     },
     {
       "data": {
-        "checksum": "ede6475214e26c5237656f3381b267609bb1470303bea118bd4d85025105da25",
-        "contents_checksum": "e15062374974a0b422807965f10d3599cfe3caf0643d62aee2d0cc5e46bc96cf",
-        "size": 1832,
-        "source": "components/google-cloud-sdk-datalab-nix-20220805142045.tar.gz",
+        "checksum": "6afdc65013c2389a52d6b8b6c7ea043b19822f31a6d3bf696e128a9bd3f8fd61",
+        "contents_checksum": "3fb8b295ae8fecb0ea685d8f6acd1cd9517f26b037a343767b21fd48ec84edc1",
+        "size": 1854,
+        "source": "components/google-cloud-sdk-datalab-nix-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3480,7 +3483,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
+        "build_number": 20220920185015,
         "version_string": "20190610"
       }
     },
@@ -3807,7 +3810,6 @@
     {
       "dependencies": [
         "gcloud-crc32c-darwin-arm",
-        "gcloud-crc32c-darwin-x86",
         "gcloud-crc32c-darwin-x86_64",
         "gcloud-crc32c-linux-arm",
         "gcloud-crc32c-linux-x86",
@@ -3874,39 +3876,6 @@
         "version_string": "1.0.0"
       }
     },
-    {
-      "data": {
-        "checksum": "1921da0b8ce346094cf85d30c76fe8dcdc49a2c1a7024e2b92fc921f1e8f4ae6",
-        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
-        "size": 104,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86-20220729144039.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "gcloud-crc32c"
-      ],
-      "details": {
-        "description": "Command line tool that calculates CRC32C hashes on local files.",
-        "display_name": "Google Cloud CRC32C Hash Tool"
-      },
-      "id": "gcloud-crc32c-darwin-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.0.0"
-      }
-    },
     {
       "data": {
         "checksum": "766f6271d8ad1de1b2b803e7aca680abc445344e30dbb448ead0b98b041ad70a",
@@ -4107,10 +4076,10 @@
     },
     {
       "data": {
-        "checksum": "ecc87f105076886c96fa5c3fa0a585c02dad5fc1ee7b3057c77d7734345a89ed",
-        "contents_checksum": "70e95c8c5184e7f15e8806f70d450dec7f5dd34b93254128a3505e78fdaeb0d5",
-        "size": 11787976,
-        "source": "components/google-cloud-sdk-gcloud-deps-20220819155753.tar.gz",
+        "checksum": "2ed9abf269d41558e85a748916225d14eb9a61ad3fa181b1c644a2d53219941b",
+        "contents_checksum": "7d0c3959b707eedc156cbdb6d6e1b2e75a69637d5efc36268639f9addf73c626",
+        "size": 11801890,
+        "source": "components/google-cloud-sdk-gcloud-deps-20220912133630.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4133,8 +4102,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220819155753,
-        "version_string": "2022.08.19"
+        "build_number": 20220912133630,
+        "version_string": "2022.09.12"
       }
     },
     {
@@ -4370,10 +4339,10 @@
     },
     {
       "data": {
-        "checksum": "51bdccd26675d35f001e8cc4559ce94d37c0d40533a3f7510efbbb8a45f3d033",
-        "contents_checksum": "fae4b5a2357238e46e5fb51f936bbc351a7af6871d0c40dfd6138d12c72f6535",
-        "size": 5092288,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20220826172526.tar.gz",
+        "checksum": "9c53b485c9da6befa0f4edc4e822fa33b78aee0918c768e6491d540c1eef9cc8",
+        "contents_checksum": "e0e0264b5a04d814ca438ccf03c5712ad6288198a29edd7ee1ae2ba3d1249d61",
+        "size": 5175748,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4398,7 +4367,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
+        "build_number": 20220923141408,
         "version_string": ""
       }
     },
@@ -4671,10 +4640,10 @@
     },
     {
       "data": {
-        "checksum": "0d5a788c9a2ce8afa11df39ca92395b896c75abc6613aeaa5bf26f11cf500000",
-        "contents_checksum": "c018a70eda52d4d450c0df6d4d0a85cc63b356c6459d0e75ae3154118d0bcda7",
-        "size": 16238934,
-        "source": "components/google-cloud-sdk-gsutil-20220812141601.tar.gz",
+        "checksum": "86455168929ba37f0d6446aabc883fbc6bf9c7317776940f2ee4708660ddba73",
+        "contents_checksum": "f3ff13f8c1b4347fb0be3a943d10539f19b482dab150e95cc6c4cefc55b8d39c",
+        "size": 16281930,
+        "source": "components/google-cloud-sdk-gsutil-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4693,16 +4662,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220812141601,
-        "version_string": "5.12"
+        "build_number": 20220923141408,
+        "version_string": "5.14"
       }
     },
     {
       "data": {
-        "checksum": "8dedc4501d4c44664dbe4bf403e7ca33d772eb92fe31622e1b0100fd7333eb06",
-        "contents_checksum": "cfed152cbb1c3bd59b818004578584d95049de6ae963f0ecfda786b7feca12f3",
-        "size": 1831,
-        "source": "components/google-cloud-sdk-gsutil-nix-20220805142045.tar.gz",
+        "checksum": "43435ae1c5c1570a279aa7ba79345a4121a040f5ae732968ce6e2802fa91cf7d",
+        "contents_checksum": "5368c71d19578ae4e3b2c2e44ef794040d45cfefcaad8137454ee1fcc75069ea",
+        "size": 1851,
+        "source": "components/google-cloud-sdk-gsutil-nix-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4727,16 +4696,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "5.11"
+        "build_number": 20220920185015,
+        "version_string": "5.13"
       }
     },
     {
       "data": {
-        "checksum": "d8619ff9a346685d60cb3c9092cecc640bc3b426079454ba78d5a57f6001006c",
-        "contents_checksum": "9dce4185b8d842133a744c2582b9d1910d358cc4b9f7b2699cbd56ea65f81c94",
-        "size": 3898,
-        "source": "components/google-cloud-sdk-gsutil-win-20220805142045.tar.gz",
+        "checksum": "e9fa362ebfd166fcd02a4a0b2be6cb1bc8070b78bc95aa6412cef27e014800a0",
+        "contents_checksum": "268fc5137f56690b853b7d9c606cf48bcc168555d8d24f02e1bb5bcdd4678305",
+        "size": 3915,
+        "source": "components/google-cloud-sdk-gsutil-win-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4758,8 +4727,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "5.11"
+        "build_number": 20220920185015,
+        "version_string": "5.13"
       }
     },
     {
@@ -4986,10 +4955,10 @@
     },
     {
       "data": {
-        "checksum": "9de67dcca25d9fe988f7bb50d51f469f15f94a18448baf324836e967ab33f00a",
-        "contents_checksum": "727cf52bb3893c60b77edd5989e9febe5445381d1a5ffeb4f9dbdbf3d1ca33ca",
+        "checksum": "7856f8122d27e23899e913ba4fad9700ee6c2abafc9abcf487248ba2db57321c",
+        "contents_checksum": "8bc4e63305e3309718a8f77c23552d310b167cb9e636e42b69c2b44f7b3657dd",
         "size": 48204,
-        "source": "components/google-cloud-sdk-kubectl-20220826172526.tar.gz",
+        "source": "components/google-cloud-sdk-kubectl-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5013,16 +4982,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "183a93dc2868f125fd74ac0907d8314806af95bcdee7dfedd2a0d6693e38220a",
-        "contents_checksum": "5cc81a6770bf326c6f9dce82a620a6a6210319969e3a4de91d567eab2b21acb8",
-        "size": 68347897,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20220722145557.tar.gz",
+        "checksum": "21d6b384830db24c47ad84eed130e0ac43c5092cafbfe64a5c2b1f767a2d3bdd",
+        "contents_checksum": "7030de0f4f7c209f9db17e0926b19bb665f81977082e1c75359235f00eabafe9",
+        "size": 82321843,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5047,16 +5016,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "f08c5e917c04dce420d4fb5fc98e4f0dbb234ed00ba81c11c7dcf6ba05da1c71",
-        "contents_checksum": "4f1cdd27d68a22e9fd4bc762f6d8d4ab6a079b2c6e52c3c2ba8f9de82b099b0d",
-        "size": 95973956,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20220722145557.tar.gz",
+        "checksum": "1e3068a62f3afa8e46782e22880ae35f6358e4b637956a7cb6116cd08aa4ff71",
+        "contents_checksum": "f217554c39fdf2744df60e20e1b3da9fa384e1f8ffc2b813ee3fdbd138f6e9b4",
+        "size": 97570066,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5081,16 +5050,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "68a90b93bcc95518e57f627fd3db2d949ac290ba457645633c6c92f22d5a02aa",
-        "contents_checksum": "e023599a6381690ffdf61952d8183b1010d0c445b5ca3f5543650cb56b31bd43",
-        "size": 84739879,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20220722145557.tar.gz",
+        "checksum": "52e38b9e2ae7a948af11d9fc4bf4d355ef15fbbcd74226710ab01f7da32ac35a",
+        "contents_checksum": "831a4170256641069a14fdfae161c780b1210938b3fa7881819cea3b3bea7c4f",
+        "size": 86262197,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5115,16 +5084,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "dbb20121a8590ae23b9b4570d9bbe1ed4ef75c0301fb5c82ba8f39d8204e3dc9",
-        "contents_checksum": "c164f5f80d3d6a6fb34faefa4a5e2f30203870fe258de483ff9da2daa636bba6",
-        "size": 85216084,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20220722145557.tar.gz",
+        "checksum": "71a1963cbeb19cfe29b65bfc50f1cf9c2468fe13632a4325160b81ecb01c6aa9",
+        "contents_checksum": "92480f7feaa3e8cda1a573eebfdca4109fb64df5f759dd3ae266a64b03cbdd26",
+        "size": 86774419,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5149,16 +5118,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "cad7f2a1e918a582f849e2a7680a901f844b67fc13185ab81ddf0df644d73a2e",
-        "contents_checksum": "ce7711c4e5f89e79ce85cfe25e733911a67a8e20de9ac19794f4a84d083f754d",
-        "size": 91318082,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20220722145557.tar.gz",
+        "checksum": "ae520fa71535f79bcc12515c6f1421fca9ece08b0ed59f7ee406756ba48561dd",
+        "contents_checksum": "0b465529d9e1674a10fc52ab12fb2db1253572ca020e9e57f2bb56be7edb14ca",
+        "size": 92944406,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5183,8 +5152,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
@@ -5217,15 +5186,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.4.3"
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "2ec95a80a5c1c165488702eecfe84a17f51c8dd0ea96e5b5b10e805bb45f61a5",
-        "contents_checksum": "2d1d1a849782dcf64e1b187387e2335277cb6801cf657e91eebd2d8582f2fe19",
-        "size": 19054821,
-        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-arm-20220729144039.tar.gz",
+        "checksum": "a7d9d1a977856dc342b82936bedfda0032e27ec4657fd380048cd7dc5de05039",
+        "contents_checksum": "2d656b34043e23ff6a98a7fb432efa86d251eb0b14c4452d17c537dc02e04eaf",
+        "size": 20108100,
+        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5249,16 +5218,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "f9f5fba90117efb21a256ced62d431d1c1257855052ca53066cb52dbaf76c960",
-        "contents_checksum": "72cdd4ed404e24c506ddddaaff6c5ea19a222dac673a21ac4a288bedc267a2f3",
-        "size": 19911397,
-        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-x86_64-20220729144039.tar.gz",
+        "checksum": "1d6d08431d911928ef8500d1979720278f8116e86ae52afc32ce0b76ec4a5fb0",
+        "contents_checksum": "497465b1a0c3a6781d2bb0b68a951af0a4d2230ae67caa84288d38b853800a53",
+        "size": 21183987,
+        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5282,16 +5251,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "b75f04ad05de495342265e6b3b65d9146cd6a0c32aa8d3c8af9cdf29ef9396a3",
-        "contents_checksum": "bd186ff699cd4a85dea551e3b2a98f9bc6b17f3c1bde5ab26de3a8013cd1b48f",
-        "size": 18716163,
-        "source": "components/google-cloud-sdk-kubectl-oidc-linux-arm-20220729144039.tar.gz",
+        "checksum": "87550a6e878b3091c8da5df8380c65f9e2579f012b7cbddc3e64fb637906fc38",
+        "contents_checksum": "2c33c85c5826938f014a33c21d28289676cccc09d7ffb87368fd94faf43b6cc1",
+        "size": 19755678,
+        "source": "components/google-cloud-sdk-kubectl-oidc-linux-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5315,16 +5284,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "a961eb557b60f2b4f85efaf1178bb2b2c00dc76aad4428e52e4675ac433b39f9",
-        "contents_checksum": "02d55ba02e330737d36b164642c351579a90d96a2618b313a36b069f3dc9eb62",
-        "size": 20095032,
-        "source": "components/google-cloud-sdk-kubectl-oidc-linux-x86_64-20220729144039.tar.gz",
+        "checksum": "cd6945af71ecfdf94c693ee22b7629ad62dc650cf0c19d58761fe260f792e36f",
+        "contents_checksum": "c2092312910a7e7e86adcd8d72c9e97d7d9757d6dce2f3e24124d9bcadd0d9eb",
+        "size": 21362894,
+        "source": "components/google-cloud-sdk-kubectl-oidc-linux-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5348,16 +5317,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "58504d03cb89202ae39a199cd099d52bd370698a231dcc69636c583d58cda6f0",
-        "contents_checksum": "61fea21e4e483439b865217a3d6cffc20ece1e596415d1ed2fe5cf0157873332",
-        "size": 20093462,
-        "source": "components/google-cloud-sdk-kubectl-oidc-windows-x86_64-20220729144039.tar.gz",
+        "checksum": "2cf3f2460446692a81c888ec16ac7cbd838fd83acdec46e99bd9225ed49a5d67",
+        "contents_checksum": "6477f1e7ad0e16d891b1b47c201c2bf0e4409789893be60e1697593c58f74025",
+        "size": 21470876,
+        "source": "components/google-cloud-sdk-kubectl-oidc-windows-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5381,16 +5350,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "1.4.3"
+        "build_number": 20220923141408,
+        "version_string": "1.4.4"
       }
     },
     {
       "data": {
-        "checksum": "a4ab96118718d8deb17e4a6366e710016cd724e0f9aa748b12337f692f2a3560",
-        "contents_checksum": "4ef9d705ffbbe3a250f977e96144284b6eb5de741022baf9cf891b3701f3b1ae",
-        "size": 89788788,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20220722145557.tar.gz",
+        "checksum": "28440941a732c6dfda5f05efc0cba74023c913f825871c90ae3c06b14ad2bdda",
+        "contents_checksum": "95a17b296f14a9d7d0dfced9ad0a55c941fccc83c99b168b3ba9853e3adba360",
+        "size": 91332851,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5417,16 +5386,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
       "data": {
-        "checksum": "a6b1959aebd022162d6fdbc83c98112a7a7fd8fc1a9d753c8c76720b94e44875",
-        "contents_checksum": "3159a9b26c49fd74a95e88235d7d0ce4c9424639121557870161d94ae4c1cc91",
-        "size": 92776963,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20220722145557.tar.gz",
+        "checksum": "b21d319af27d9765f51be9c3b44807c3ca1769beec3674568dc81409f6334186",
+        "contents_checksum": "a87f48bab704f3f53d9d7b7ea2280a60c793963387d24b0db227e8502ea2995a",
+        "size": 94323359,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5453,8 +5422,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.22.12"
+        "build_number": 20220923141408,
+        "version_string": "1.22.14"
       }
     },
     {
@@ -5783,6 +5752,204 @@
         "version_string": "1.5.4"
       }
     },
+    {
+      "dependencies": [
+        "log-streaming-darwin-arm",
+        "log-streaming-darwin-x86_64",
+        "log-streaming-linux-arm",
+        "log-streaming-linux-x86_64",
+        "log-streaming-windows-x86_64"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming",
+      "is_configuration": false,
+      "is_hidden": false,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm",
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX",
+          "MACOSX",
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 0,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "2d038a49773005dbca959451cb68376ee7350d5ef6ef203da00238bbc92ba3ba",
+        "contents_checksum": "43a1da489e8b9c536778d69bbcca31c3e26ac8e8adee8305c25b5ccd9d5bcfb5",
+        "size": 12250253,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-arm-20220923141408.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "log-streaming"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming-darwin-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20220923141408,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "2e24ef158bf59bc13e64305464923e34a3c5a22eebed42994fd8bd2262c8de4e",
+        "contents_checksum": "14a71125b30e23301f0a52ec57ecf1fa8cd84f0c972bcec5d8ab53fbd5bb2b82",
+        "size": 12632972,
+        "source": "components/google-cloud-sdk-log-streaming-darwin-x86_64-20220923141408.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "log-streaming"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming-darwin-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20220923141408,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "eb647953fb3921dbe63f2b5d642a524d4cca2212ef4235ac037d7622b6686521",
+        "contents_checksum": "8a83ad4a79e8269b11fc4f8b279f8e97c7a6318d4236663e166219fb76e7ae8d",
+        "size": 12118626,
+        "source": "components/google-cloud-sdk-log-streaming-linux-arm-20220923141408.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "log-streaming"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming-linux-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20220923141408,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "c422d2a99e2354b6cf57717eeb33c39af64d458ea023909aeac65d8cf3a35991",
+        "contents_checksum": "bfecc7629c23e684ac4638b9ea54b887f31c5ffbbf62f42153915e133085da23",
+        "size": 14329668,
+        "source": "components/google-cloud-sdk-log-streaming-linux-x86_64-20220923141408.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "log-streaming"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming-linux-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20220923141408,
+        "version_string": "0.1.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "4f183757d5f71b19f2894dd357ead27a5cfc2463912e6fa2221521844e235cf4",
+        "contents_checksum": "10e1197c43d20fb5b3a53fa79b04323f7eaa42afb6e15fac35799f7de00be2eb",
+        "size": 12777192,
+        "source": "components/google-cloud-sdk-log-streaming-windows-x86_64-20220923141408.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "log-streaming"
+      ],
+      "details": {
+        "description": "Provides log streaming services.",
+        "display_name": "Log Streaming"
+      },
+      "id": "log-streaming-windows-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20220923141408,
+        "version_string": "0.1.0"
+      }
+    },
     {
       "dependencies": [
         "minikube-darwin-arm",
@@ -5813,15 +5980,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.26.1"
+        "version_string": "1.27.0"
       }
     },
     {
       "data": {
-        "checksum": "27a35a1156344d63a44e376956e024a8031b1eeaf8adc0c1833b10d838bf7afe",
-        "contents_checksum": "e4101d218a7ce1f361ebffa3b2940dc45e496796e29415ad8f6913b8d2c06ab4",
-        "size": 30786798,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20220805142045.tar.gz",
+        "checksum": "5a63b4052f5892e5723d62b812eea09d4bb20218e1c8986527c218b7e0e5b2b2",
+        "contents_checksum": "98639bbd563712ce9ac35a72de5382da64af64783a8adc5986dfd01367928015",
+        "size": 31131878,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5845,16 +6012,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.26.1"
+        "build_number": 20220923141408,
+        "version_string": "1.27.0"
       }
     },
     {
       "data": {
-        "checksum": "e851e190b2a4747d32f72ba2caaf9cda7bbf6a67b1c357a221598ee9af04eb52",
-        "contents_checksum": "40b12f79e6446f3d5cbbc3133069cd7349e0ce7744959362b235345329aae84e",
-        "size": 31814476,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20220805142045.tar.gz",
+        "checksum": "1f58909a020d0a8a1ff3aa20dd71cd0148cf16adf323230ddb35e91421945afc",
+        "contents_checksum": "847392870c71810c7f038f2da223e5162cd58a2e4b277e04b03839cd89f12d55",
+        "size": 32365761,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5878,16 +6045,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.26.1"
+        "build_number": 20220923141408,
+        "version_string": "1.27.0"
       }
     },
     {
       "data": {
-        "checksum": "793a34c028e32ed307023aed42012f89bf1677e8ef004b785b10816bd3c1347d",
-        "contents_checksum": "eeea49fc6d42b8b6aca0b5cbcc18e594042d24bdda142e530b7b4ca5b250c100",
-        "size": 30251095,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20220805142045.tar.gz",
+        "checksum": "e4d3268beb0091f8431d85b260381cd5204c891b54feba5410dcc6738f767a12",
+        "contents_checksum": "f217a95d3c5ebb18055d48b9b7aa278a0211914591bc01366a53b6eb4bcaddc2",
+        "size": 30626509,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5911,16 +6078,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.26.1"
+        "build_number": 20220923141408,
+        "version_string": "1.27.0"
       }
     },
     {
       "data": {
-        "checksum": "f8018c1c90f3aaa7d6d16ebdd6fc9f9f4fe1278278257dc8baedbea8faaea055",
-        "contents_checksum": "c9a2f9ed229eab8c0bae77fd9eaa2bd1c287383db3f4395cf5131a8bb20abbe2",
-        "size": 32405345,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20220805142045.tar.gz",
+        "checksum": "c41f2b5b94a91b4d712fe68bb9ee84a81c0afc862b71c71cd68c55b822781faa",
+        "contents_checksum": "89cff2f8b843db2a4b411cc8593e4bf623a9c2fdd89fc63f1e42eb9dd2bc9263",
+        "size": 32992037,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5944,16 +6111,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.26.1"
+        "build_number": 20220923141408,
+        "version_string": "1.27.0"
       }
     },
     {
       "data": {
-        "checksum": "1b3a3552de1ec3cf7b23b4add0a225272122953bc1588f24022fc68fbb331bed",
-        "contents_checksum": "1e5745e14161ac8df58286ceab2412c42ba9612b7ca689c5175b32c49384bc04",
-        "size": 32246442,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20220805142045.tar.gz",
+        "checksum": "4461b0d6dce2ad476d7c40c3bd55a13855a6f3cffb21b4dc22728f36cb6fce13",
+        "contents_checksum": "b05dcba039ce63ec98e9a42da93f262246e7d0b775f87b5823a37a78dc937305",
+        "size": 32922362,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5977,8 +6144,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.26.1"
+        "build_number": 20220923141408,
+        "version_string": "1.27.0"
       }
     },
     {
@@ -6006,15 +6173,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.12.2-rc.2"
+        "version_string": "1.13.0-rc.7"
       }
     },
     {
       "data": {
-        "checksum": "3d68d8a604dcf4123f7e52b839ab67909956cbee8bef9f592ae31173a0c77e59",
-        "contents_checksum": "72b328cc2cd63d282976b31e57b9391789a45e629d114c5bfa701fb1b20bc6df",
-        "size": 25577195,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20220826172526.tar.gz",
+        "checksum": "e3b8394db81bd917f498d4c64f3002a1e462a2176503c9780406e2bfcb2c0764",
+        "contents_checksum": "6ca04e9e59fc7f84e1cc154b1e502f1503b10c3965a0208140fa405d6167ab62",
+        "size": 25595518,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6038,16 +6205,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.12.2-rc.2"
+        "build_number": 20220920185015,
+        "version_string": "1.13.0-rc.7"
       }
     },
     {
       "data": {
-        "checksum": "6ffb0aaa5b7d76ce29a8460da26014eef438d077bfecf440198df041c17cedfe",
-        "contents_checksum": "bb0711b94470949df670ebedd6dccad98334276aab1547750be9b73ba31f9079",
-        "size": 26179434,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20220826172526.tar.gz",
+        "checksum": "04542a9dbdb94a0cc4f28a7c61d1f8883a9918366fa2b7449458431c8eed78e2",
+        "contents_checksum": "e916b7982d9ac6827821d0d020976818ce85438cf1a5dd0a8d5daf0610101bbc",
+        "size": 26198140,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20220920185015.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6071,8 +6238,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.12.2-rc.2"
+        "build_number": 20220920185015,
+        "version_string": "1.13.0-rc.7"
       }
     },
     {
@@ -6764,10 +6931,10 @@
     },
     {
       "data": {
-        "checksum": "a070114060f948bdfd1ed7f1947098b042aa260d5123f0d60fa0e145795619c9",
-        "contents_checksum": "2089133ad95150f0c960621fbd43ce19e12550bf9fc1e83af6f53e08ba99807b",
-        "size": 36344281,
-        "source": "components/google-cloud-sdk-tests-20220826172526.tar.gz",
+        "checksum": "6e094c6fb35304bded5f23069152591bfeff44a53e263a09f2412dd193b86844",
+        "contents_checksum": "55b77011bbfe6163f84c590d8ae3b8f122a640024aa6c872ced74d0bdcc2f1e7",
+        "size": 36483380,
+        "source": "components/google-cloud-sdk-tests-20220923141408.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6784,8 +6951,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "2022.08.26"
+        "build_number": 20220923141408,
+        "version_string": "2022.09.23"
       }
     }
   ],
@@ -6804,11 +6971,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20220826172526,
+  "revision": 20220923141408,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "400.0.0"
+  "version": "404.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 5c634ff61e01..8a0c6ce570ff 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,32 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "400.0.0";
+  version = "404.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-x86_64.tar.gz";
-        sha256 = "0i9xvg26d4rl3nas49rmxbmbwq127nwvgp0di7rszddj63wj7py9";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-404.0.0-linux-x86_64.tar.gz";
+        sha256 = "0s2qr7krzd9z6s2i00qksxnxd1fcp318gxg8fm46rgh2r482k2k5";
       };
     x86_64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-darwin-x86_64.tar.gz";
-        sha256 = "0ajywp16105yhxs5hv4cz7vg3jr9wqggb0fcimb23qpvn3xqh6xw";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-404.0.0-darwin-x86_64.tar.gz";
+        sha256 = "11kzzny8a3xs1lijwwkv60qnmcxbfgzpmrdcqbcf6957b5ml6rsl";
       };
     aarch64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-arm.tar.gz";
-        sha256 = "0dpl7cd1z05q0mgp5qxn23jjsvjhbfxhpjbd4pmhl62qp8x4m5mm";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-404.0.0-linux-arm.tar.gz";
+        sha256 = "11yzs4cc9cn8xwv51mc2qmx84nbvv1zragsdy38wrmfpd5m27jx3";
       };
     aarch64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-darwin-arm.tar.gz";
-        sha256 = "16lxw3vrydzn36zwvl74akfgxx6m7mrjfd3dc8kvl1wvbbdqqz3j";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-404.0.0-darwin-arm.tar.gz";
+        sha256 = "03bc1hk3blky9x8wf3lhpblxv1zyq23wimzwd7bb00h35935x449";
       };
     i686-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-x86.tar.gz";
-        sha256 = "09mn21ii17h8rfcmkwgmm3wpkiykgw9kc1dxjpaazxvxbmx0bi2y";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-404.0.0-linux-x86.tar.gz";
+        sha256 = "0zhx9xbp090acdxlii7m94j792nlbvl4agjy35q1z8pi45hc7nl9";
       };
   };
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
index ce19ef1a6e30..114342010f68 100755
--- a/pkgs/tools/admin/google-cloud-sdk/update.sh
+++ b/pkgs/tools/admin/google-cloud-sdk/update.sh
@@ -6,7 +6,7 @@ BASE_URL="$CHANNEL_URL/downloads/google-cloud-sdk"
 
 # Version of Google Cloud SDK from
 # https://cloud.google.com/sdk/docs/release-notes
-VERSION="400.0.0"
+VERSION="404.0.0"
 
 function genMainSrc() {
     local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"

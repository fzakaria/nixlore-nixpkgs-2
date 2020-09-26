From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers: update
Date: Sat, 26 Sep 2020 18:32:03 +0000
Message-ID: <98882.patch.a9cbde403bab@nixpkgs.nixlore.dev>
In-Reply-To: <98882@nixpkgs.nixlore.dev>
References: <98882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98882/commits/a9cbde403babb0683feba6e92761093a5fc18540
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/data.nix      | 754 ++++++++++--------
 1 file changed, 417 insertions(+), 337 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
index 117fb874bc02..695ab488742d 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/data.nix
@@ -2,11 +2,11 @@
 {
   aci =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-aci";
-      rev     = "v0.2.3";
-      version = "0.2.3";
-      sha256  = "0sk0pp178w03fhsb65b9mpim1l4wqfnv9r9x64kiapjnvfb1rz3j";
+      rev     = "v0.4.0";
+      version = "0.4.0";
+      sha256  = "0dsm46rqv9avpgf0by2csaq9lfgjdmg9kzhyxnx5zirhv86crq0g";
     };
   acme =
     {
@@ -16,21 +16,29 @@
       version = "1.5.0";
       sha256  = "1h53bgflchavnn4laf801d920bsgqqg0ph4slnf7y1fpb0mz5vdv";
     };
+  ad =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-ad";
+      rev     = "v0.1.0";
+      version = "0.1.0";
+      sha256  = "0f78wlaqkjz2y19fc1vjka7h8sjb2jcvip9r5vx12h59vsaav668";
+    };
   akamai =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-akamai";
-      rev     = "v0.7.1";
-      version = "0.7.1";
-      sha256  = "0mg81147yz0m24xqljpw6v0ayhvb4fwf6qwaj7ii34hy2gjwv405";
+      rev     = "v0.8.1";
+      version = "0.8.1";
+      sha256  = "1kc6lyqh3dyci8vqf4zjmqslh53fzmkzv4s16ir2r7jp3z3hv4ri";
     };
   alicloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-alicloud";
-      rev     = "v1.86.0";
-      version = "1.86.0";
-      sha256  = "1hbv9ah7fd173sapwgsbg7790piwxw9zx90wfj5vz5b96ggbg28d";
+      rev     = "v1.94.0";
+      version = "1.94.0";
+      sha256  = "1g1pvyn2qgwnash0ry59fl92kinq5xhn2jb2a4nsvssiahvdfbh4";
     };
   archive =
     {
@@ -52,49 +60,65 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-auth0";
-      rev     = "v0.11.0";
-      version = "0.11.0";
-      sha256  = "1dkcgzvvwmw5z5q4146jk0gj5b1zrv51vvkhhjd8qh9ipinipn97";
+      rev     = "v0.14.0";
+      version = "0.14.0";
+      sha256  = "116jf95mwjzwld04lbcv8a0riavw88akgw5zbk83y929wdlk3fbi";
     };
   aviatrix =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-aviatrix";
-      rev     = "v2.14.1";
-      version = "2.14.1";
-      sha256  = "137z7fgy5gp9n9fdvllyjh3nkbalrs2giqljfldbllymhvrv7xgr";
+      rev     = "v2.16.0";
+      version = "2.16.0";
+      sha256  = "1xcmrqyrkzdlj0qvg2ncm68gdng3dwzyvqj0igh54pxyxq7rfhr9";
     };
   avi =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-avi";
-      rev     = "v0.2.2";
-      version = "0.2.2";
-      sha256  = "0dgpjg6iw21vfcn4i0x6x1l329a09wrd2jwghrjigwlq68wd835d";
+      rev     = "v0.2.3";
+      version = "0.2.3";
+      sha256  = "14x555pyym3wh3yfs670wva8m3sm5viwy84ihm4i4h030iiz9b9c";
     };
   aws =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-aws";
-      rev     = "v2.65.0";
-      version = "2.65.0";
-      sha256  = "005vs1qd6payicxldc9lr4w6kzr58xw9b930j52g1q7hlddl5mbb";
+      rev     = "v3.8.0";
+      version = "3.8.0";
+      sha256  = "1dh2zrh246y8kkjd3yms5yj3niziky0lk55fyyswksl19byn3d1l";
     };
   azuread =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-azuread";
-      rev     = "v0.10.0";
-      version = "0.10.0";
-      sha256  = "0i9xrsqgh1024189hihm2nqrcy2pcyf1bwxnamwmwph5cas6hfb3";
+      rev     = "v1.0.0";
+      version = "1.0.0";
+      sha256  = "0cnjf6a364ihj0z1jy75jhgiz26wakjl0qxghwmmza9r69812smm";
+    };
+  azure-classic =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-azure-classic";
+      rev     = "v0.1.1";
+      version = "0.1.1";
+      sha256  = "11myqq3wnxvpysjycvwg7b14ll8d9vkn06xb3r26kmc42fkl5xv1";
+    };
+  azuredevops =
+    {
+      owner   = "terraform-providers";
+      repo    = "terraform-provider-azuredevops";
+      rev     = "v0.0.1";
+      version = "0.0.1";
+      sha256  = "1xy3p24y3k7svd8c5mwl09jgzmh0y8jjihfk8grfv0snjd1wkqgj";
     };
   azurerm =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-azurerm";
-      rev     = "v2.13.0";
-      version = "2.13.0";
-      sha256  = "0aj19vy1flpb2233rxaypjcfimjr1wfqri1m3p15dy1r108q84r7";
+      rev     = "v2.29.0";
+      version = "2.29.0";
+      sha256  = "1i8v5kma9qzqxwm4ka9pfp68243nwlv1zdhab976pbkl7ibkslfk";
     };
   azurestack =
     {
@@ -108,17 +132,17 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-baiducloud";
-      rev     = "v1.2.0";
-      version = "1.2.0";
-      sha256  = "1s2vk4vjni5nc50pdw60pm0grrf835xy551i6d4cmfxkkpqx3f6f";
+      rev     = "v1.9.0";
+      version = "1.9.0";
+      sha256  = "0ddrpj1ipcbw93jpajybb5v0c59rq7rpj5ypafl9z8girpa4df1g";
     };
   bigip =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-bigip";
-      rev     = "v1.2.0";
-      version = "1.2.0";
-      sha256  = "0z0l4j8sn8yf6kw5sbyhp6s0046f738lsm650skcspqa5f63mbd9";
+      rev     = "v1.3.0";
+      version = "1.3.0";
+      sha256  = "11qy7kd96clxybdw38a3rmygfnbb59bq90nmyj0ag3gpjigwqd1a";
     };
   bitbucket =
     {
@@ -130,7 +154,7 @@
     };
   brightbox =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-brightbox";
       rev     = "v1.3.0";
       version = "1.3.0";
@@ -140,9 +164,9 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-checkpoint";
-      rev     = "v1.0.2";
-      version = "1.0.2";
-      sha256  = "0zypjcg1z8fkz31lfhysxx42lpw8ak4aqgdis6rxzqbnkk491fjp";
+      rev     = "v1.0.3";
+      version = "1.0.3";
+      sha256  = "1jysq89qj4rzv42jgansiwfmj0ip0b8g1g7bzygk4gn178r5vyrn";
     };
   chef =
     {
@@ -160,9 +184,17 @@
       version = "1.0.0";
       sha256  = "1z6ai6q8aw38kiy8x13rp0dsvb4jk40cv8pk5c069q15m4jab8lh";
     };
+  circonus =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-circonus";
+      rev     = "v0.10.0";
+      version = "0.10.0";
+      sha256  = "1p6f3h0pvni86j8n9z4sghwzfb5s5v82zcaxw47bvjyqgblzp40q";
+    };
   ciscoasa =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-ciscoasa";
       rev     = "v1.2.0";
       version = "1.2.0";
@@ -170,19 +202,27 @@
     };
   clc =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-clc";
       rev     = "v0.1.0";
       version = "0.1.0";
       sha256  = "0gvsjnwk6xkgxai1gxsjf0hsjxbv8d8jg5hq8yd3hjhc6785fgnf";
     };
-  cloudflare =
+  cloudamqp =
     {
       owner   = "terraform-providers";
+      repo    = "terraform-provider-cloudamqp";
+      rev     = "v1.8.0";
+      version = "1.8.0";
+      sha256  = "121ffzar3zbghi2axxhq4dc539ma19iazi8gd77mzx5la0gd8q6d";
+    };
+  cloudflare =
+    {
+      owner   = "hashicorp";
       repo    = "terraform-provider-cloudflare";
-      rev     = "v2.7.0";
-      version = "2.7.0";
-      sha256  = "1r18lxhfi2sd42ja4bzxbkf5bli8iljrpqbgdcn1a7rcf44vnxa2";
+      rev     = "v2.8.0";
+      version = "2.8.0";
+      sha256  = "160zjx8haqgqs13ddpfw680h0i95by52lqgwqlllhfj1bq9r88sh";
     };
   cloudinit =
     {
@@ -196,9 +236,9 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-cloudscale";
-      rev     = "v2.1.2";
-      version = "2.1.2";
-      sha256  = "052pa17a77fkmhvygfgmpz87xlc08qvz1apzc2scg2449xfdv7zb";
+      rev     = "v2.2.0";
+      version = "2.2.0";
+      sha256  = "08w7nrdns0f96gmgns0718wjymzv6grbw9qjcaw2w7za7n7ajvhh";
     };
   cloudstack =
     {
@@ -220,57 +260,57 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-cohesity";
-      rev     = "v0.1.0";
-      version = "0.1.0";
-      sha256  = "1yifipjf51n8q9xyqcmc4zjpszmpyzb330f4zas81hahjml78hgx";
+      rev     = "v1.0.0";
+      version = "1.0.0";
+      sha256  = "1ln1l880p6xhaxds3z11fb4lm0xkniz1rfqmjmzj6wvbhb84ph0b";
     };
   constellix =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-constellix";
-      rev     = "v0.1.0";
-      version = "0.1.0";
-      sha256  = "14y0v8ilbrjj0aymrw50fkz2mihnwyv83z8a9f8dh399s8l624w1";
+      rev     = "v0.3.0";
+      version = "0.3.0";
+      sha256  = "1sd968sr9la439ca5mvsp33pk2f6a7sr406rshgskdqla5nzj5m8";
     };
   consul =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-consul";
-      rev     = "v2.8.0";
-      version = "2.8.0";
-      sha256  = "1brd0fp9ksc3x8cygxm0k2q1sh4v5x89298pnidg6xirn41lvcr4";
+      rev     = "v2.10.0";
+      version = "2.10.0";
+      sha256  = "1p3ddyw4j2gk7w1rqhk1pzgs6p3qvgfr4v74z69i7ga5ng0x5mba";
     };
   ct =
     {
       owner   = "poseidon";
       repo    = "terraform-provider-ct";
-      rev     = "v0.5.0";
-      version = "0.5.0";
-      sha256  = "1zqfaxlyhr9vpqj2qqpfyh1f1nfpynb7c5ris6mdmy9zin55ppni";
+      rev     = "v0.6.1";
+      version = "0.6.1";
+      sha256  = "0hh3hvi8lwb0h8x9viz5p991w94gn7354nw95b51rdmir9qi2x89";
     };
   datadog =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-datadog";
-      rev     = "v2.7.0";
-      version = "2.7.0";
-      sha256  = "0cq11cjcm2nlszqhsrj425mk8dp0h5ljrrn7jplrbffp8g6wvadd";
+      rev     = "v2.12.0";
+      version = "2.12.0";
+      sha256  = "1xxv9zazxygy1823yih8dg51nnd1knsv5w9fjqcd0936qfz8jypk";
     };
   digitalocean =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-digitalocean";
-      rev     = "v1.19.0";
-      version = "1.19.0";
-      sha256  = "0plfkwkfb19f7bzky4jfa2kmkqvbah02c6j6applsd3jyiawpbgy";
+      rev     = "v1.20.0";
+      version = "1.20.0";
+      sha256  = "06kfwrjx36lp271gmf59frp30saj0g84vhd9slhsg5fdyn7hhynv";
     };
   dme =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-dme";
-      rev     = "v0.1.0";
-      version = "0.1.0";
-      sha256  = "1ipqw1sbx0i9rhxawsysrqxvf10z8ra2y86xwd4iz0f12x9drblv";
+      rev     = "v0.1.1";
+      version = "0.1.1";
+      sha256  = "0pdw23rgg0gz0xw61zg5r9rrk423idvdx5rhajw3pdc5c75cdzl7";
     };
   dnsimple =
     {
@@ -292,17 +332,17 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-docker";
-      rev     = "v2.7.1";
-      version = "2.7.1";
-      sha256  = "1jqnlc3dfy354yjdkj8iyxv0vamyxgmwxmhjim11alwzwjafbv9s";
+      rev     = "v2.7.2";
+      version = "2.7.2";
+      sha256  = "0kgmqrg2n4x6p82bm4hw22kimmdblafym8mq0ljf81k1wifz3dla";
     };
   dome9 =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-dome9";
-      rev     = "v1.19.0";
-      version = "1.19.0";
-      sha256  = "190q74aaa1v7n7pqcri8kib0g0d4njf9dzm3cygyzmsjs3pxj1lc";
+      rev     = "v1.20.1";
+      version = "1.20.1";
+      sha256  = "0g7kwb4927vcbcwjl6sppwixqhvgj5md4d3x30dcq22fbm0wn91b";
     };
   dyn =
     {
@@ -314,11 +354,11 @@
     };
   exoscale =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-exoscale";
-      rev     = "v0.16.2";
-      version = "0.16.2";
-      sha256  = "102z4v3shk0as76v90151j4c6p93wy16m1hzzk1yp50dlc8ffsks";
+      rev     = "v0.17.1";
+      version = "0.17.1";
+      sha256  = "1gyf1ifqlm652ysnrvradlrynmdn8q015cd33rwnk4y7v8nvidqn";
     };
   external =
     {
@@ -330,67 +370,67 @@
     };
   fastly =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-fastly";
-      rev     = "v0.16.1";
-      version = "0.16.1";
-      sha256  = "1pjrcw03a86xgkzcx778f7kk79svv8csy05b7qi0m5x77zy4pws7";
+      rev     = "v0.19.2";
+      version = "0.19.2";
+      sha256  = "1kr5hkh8mgmzyn9n0fy1sfss4n375rf9lzy32i49r49l41lm5404";
     };
   flexibleengine =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-flexibleengine";
-      rev     = "v1.12.1";
-      version = "1.12.1";
-      sha256  = "0klxi40dd3a4dp7gjsjjwh6zv2m94hh6mk5m9g0dyhvn0r28w5j2";
+      rev     = "v1.15.0";
+      version = "1.15.0";
+      sha256  = "0wnjajq1ckbqn5wbaqnqgzilcrzqfr64mv60bwlg7likhpiw58xb";
     };
   fortios =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-fortios";
-      rev     = "v1.2.0";
-      version = "1.2.0";
-      sha256  = "0sqp23pyldxjkfw33xn5l5fqs4vn00kkfhy9wnl690wn0cwmldbx";
+      rev     = "v1.3.0";
+      version = "1.3.0";
+      sha256  = "0bwark04i33zbbmf8fbfwpqf86ldg1db8s4s9b1m6yi2ll11wqcx";
     };
   genymotion =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-genymotion";
-      rev     = "v1.1.0";
-      version = "1.1.0";
-      sha256  = "02jpr3cm7rrf810c69sr6lcxzvxpnf7icc5z80gnvg67wwfg4ph4";
+      rev     = "v1.2.0";
+      version = "1.2.0";
+      sha256  = "00b18jjm7i78njszqywj30ddvzvyg217ywn54wagamyqfhwa1ggh";
     };
   github =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-github";
-      rev     = "v2.8.0";
-      version = "2.8.0";
-      sha256  = "11aw9wqnayl786hvbgnb9ijijaipaggj18vkn5y0kcj2v4dwq4wg";
+      rev     = "v3.0.0";
+      version = "3.0.0";
+      sha256  = "0kq9hh4fq4y2k2mfg1kdrpnbqla95ims5rnlhf9yppy9v329dzb5";
     };
   gitlab =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-gitlab";
-      rev     = "v2.9.0";
-      version = "2.9.0";
-      sha256  = "0l0b69nxxskpsylcgli2sm9qq7p4hw96dsri24w38shhnxmpysbb";
+      rev     = "v2.11.0";
+      version = "2.11.0";
+      sha256  = "1ydvq8hfl8s7k2xs4qq52fn8awap8s4ysm8b4j8qca8mpxbbng05";
     };
   google-beta =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-google-beta";
-      rev     = "v3.18.0";
-      version = "3.18.0";
-      sha256  = "1rsaqrgr6ddgx1pala83y70dk32s0mvf6vi877awmimxjzsa1l4r";
+      rev     = "v3.40.0";
+      version = "3.40.0";
+      sha256  = "1s71zl07n8cbcz2k8adi5bb9mfx15rhrrr6j21j4sr71azfwfbcc";
     };
   google =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-google";
-      rev     = "v3.18.0";
-      version = "3.18.0";
-      sha256  = "18cxl1qw1wyvzvhgjm1s3c19hbi5z9s6mipgazhrac70myw8dmy7";
+      rev     = "v3.40.0";
+      version = "3.40.0";
+      sha256  = "03q9l5rwf7jq8fsrk6fgj4lv14qxd0045avzdkmk0k95z70p5b69";
     };
   grafana =
     {
@@ -402,43 +442,51 @@
     };
   gridscale =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-gridscale";
-      rev     = "v1.6.0";
-      version = "1.6.0";
-      sha256  = "00l3cwvyyjk0n3j535qfj3bsf1s5l07786gnxycj0f8vz3a06bcq";
+      rev     = "v1.6.2";
+      version = "1.6.2";
+      sha256  = "10gv6zbnh5lbn84ajxaf7m7h1a4p7zra8afw80bwlgzg7g6hx57a";
+    };
+  hashicups =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-hashicups";
+      rev     = "v0.3.0";
+      version = "0.3.0";
+      sha256  = "1p770hda8sx4ib1f64hr1m3iq9kpa725rlqqs6hdlflqlycgkxp7";
     };
   hcloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-hcloud";
-      rev     = "v1.16.0";
-      version = "1.16.0";
-      sha256  = "09v2bg4ffyh4ibz449dygxgd7mvjgh4b2r242l3cwi7pzn66imrz";
+      rev     = "v1.19.0";
+      version = "1.19.0";
+      sha256  = "0kxfyjab6js40l46i1w0x5by4nr4f613qsczcm5nh0y4c17jkz76";
     };
   hedvig =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-hedvig";
-      rev     = "v1.1.1";
-      version = "1.1.1";
-      sha256  = "1gd26jm9frn52hy2vm5sv003lbai5sjgdign6akhjmw5sdsmfr05";
+      rev     = "v1.2.0";
+      version = "1.2.0";
+      sha256  = "1qz20v0siclgspmp9li4z4br7s82b0gfwwn4zh13g4bhjs22wn5d";
     };
   helm =
     {
       owner   = "hashicorp";
       repo    = "terraform-provider-helm";
-      rev     = "v1.2.2";
-      version = "1.2.2";
-      sha256  = "1hjlf0pzc9jkcvqi52kvqwmd8v0cvnhhcbahzxmv0zkdwh310c12";
+      rev     = "v1.3.0";
+      version = "1.3.0";
+      sha256  = "1d18nk2b69h4l86al7nds8pwy4kkcz46d4yiz5lz51lq11ss4gyd";
     };
   heroku =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-heroku";
-      rev     = "v2.4.1";
-      version = "2.4.1";
-      sha256  = "10dacnd0y8q952s53n5myy08slw349pbfddjz63wcblcjyhvq0df";
+      rev     = "v2.5.0";
+      version = "2.5.0";
+      sha256  = "0czssx1k95bdcmmc6h80p2ffd2k9lmlicb8lrywc6qy4r748wacm";
     };
   http =
     {
@@ -450,7 +498,7 @@
     };
   huaweicloudstack =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-huaweicloudstack";
       rev     = "v1.2.0";
       version = "1.2.0";
@@ -458,27 +506,27 @@
     };
   huaweicloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-huaweicloud";
-      rev     = "v1.14.0";
-      version = "1.14.0";
-      sha256  = "10g5xl3pspzmj0bjzqbw3br4k7kh2jplph06f7sz2zg9dncl4h5z";
+      rev     = "v1.17.0";
+      version = "1.17.0";
+      sha256  = "1sqkc83r57yd277ndczfdj249ajrxr1m6pk5kqs7v8gkr61q8zx8";
     };
   ibm =
     {
       owner   = "IBM-Cloud";
       repo    = "terraform-provider-ibm";
-      rev     = "v1.7.0";
-      version = "1.7.0";
-      sha256  = "1kb2dxdygvph65hh7qiba9kl9k5aygxxvx3x1qi28jwny594j82a";
+      rev     = "v1.12.0";
+      version = "1.12.0";
+      sha256  = "0d0mm9x6v0ggkpg9a62q8g9lcfjrazjdm5h5rdnyz6yb0xkffai9";
     };
   icinga2 =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-icinga2";
-      rev     = "v0.3.0";
-      version = "0.3.0";
-      sha256  = "0xwjxb84glhp9viqykziwanj696w2prq4r7k0565k0w3qiaz440v";
+      rev     = "v0.4.0";
+      version = "0.4.0";
+      sha256  = "1ddnhbbxbzm4ln6259crvrafgiqcgk7wgpbv90yb48k4zlypzg5q";
     };
   ignition =
     {
@@ -500,17 +548,17 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-influxdb";
-      rev     = "v1.3.0";
-      version = "1.3.0";
-      sha256  = "19af40g8hgz2rdz6523v0fs71ww7qdlf2mh5j9vb7pfzriqwa5k9";
+      rev     = "v1.3.1";
+      version = "1.3.1";
+      sha256  = "10ha7b5c2fq8sg45m10bmf2l5jimx8xi3f1mx6hndvsqswxm88yn";
     };
   infoblox =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-infoblox";
-      rev     = "v1.0.0";
-      version = "1.0.0";
-      sha256  = "0p95y5w3fzddygmsjc0j60z0f4aazvy5iwbwszj0i8gs42qhda2f";
+      rev     = "v1.1.0";
+      version = "1.1.0";
+      sha256  = "0zf7rsch28y682594lgvrqsnf3680amjakx6bs1i47l4hag1c6ww";
     };
   jdcloud =
     {
@@ -524,29 +572,37 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-ksyun";
-      rev     = "v1.0.0";
-      version = "1.0.0";
-      sha256  = "1vcx612bz2p0rjsrx11j6fdc0f0q2jm5m3xl94wrpx9jjb7aczvc";
+      rev     = "v1.0.1";
+      version = "1.0.1";
+      sha256  = "1r429d0ng0fjhi20ljddcc4yprnhlhyfy98sy6l8vi2fn6mmmj61";
     };
   kubernetes-alpha =
     {
       owner   = "hashicorp";
       repo    = "terraform-provider-kubernetes-alpha";
-      rev     = "nightly20200608";
-      version = "nightly20200608";
-      sha256  = "1g171sppf3kq5qlp6g0qqdm0x8lnpizgw8bxjlhp9b6cl4kym70m";
+      rev     = "v0.2.1";
+      version = "0.2.1";
+      sha256  = "0ga4n1wbbf34i2w96xflbm8439hxfcmkx7wplab6lwiafcsrf5zv";
     };
   kubernetes =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-kubernetes";
-      rev     = "v1.11.3";
-      version = "1.11.3";
-      sha256  = "13j4xwibjgiqpzwbwd0d3z1idv0lwz78ip38khhmhwa78mjjb4zz";
+      rev     = "v1.13.2";
+      version = "1.13.2";
+      sha256  = "0kwxsmwrvk9n3fcqwwhjg3vl4l8043f6ads4gc8zf66cavx8y1lb";
     };
-  launchdarkly =
+  lacework =
     {
       owner   = "terraform-providers";
+      repo    = "terraform-provider-lacework";
+      rev     = "v0.2.4";
+      version = "0.2.4";
+      sha256  = "121525m4sjnnq3byyra36f2gxzg83zpgd8d18ly4wmc3zdaq3mza";
+    };
+  launchdarkly =
+    {
+      owner   = "hashicorp";
       repo    = "terraform-provider-launchdarkly";
       rev     = "v1.3.2";
       version = "1.3.2";
@@ -554,7 +610,7 @@
     };
   librato =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-librato";
       rev     = "v0.1.0";
       version = "0.1.0";
@@ -562,7 +618,7 @@
     };
   linode =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-linode";
       rev     = "v1.12.3";
       version = "1.12.3";
@@ -578,7 +634,7 @@
     };
   logentries =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-logentries";
       rev     = "v1.0.0";
       version = "1.0.0";
@@ -596,17 +652,17 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-mailgun";
-      rev     = "v0.4.1";
-      version = "0.4.1";
-      sha256  = "1l76pg4hmww9zg2n4rkhm5dwjh42fxri6d41ih1bf670krkxwsmz";
+      rev     = "v0.4.3";
+      version = "0.4.3";
+      sha256  = "0i1y5vfk6by1j2bb2lva5yn2bscbpma7xlf9lwyqyyjnpqq5vxm9";
     };
   matchbox =
     {
       owner   = "poseidon";
       repo    = "terraform-provider-matchbox";
-      rev     = "v0.3.0";
-      version = "0.3.0";
-      sha256  = "1nq7k8qa7rv8xyryjigwpwcwvj1sw85c4j46rkfdv70b6js25jz3";
+      rev     = "v0.4.1";
+      version = "0.4.1";
+      sha256  = "019kynhcl1dffbfnxddrcw8dkxwxnbn36np5vkmqr7g7w6jmvi32";
     };
   metalcloud =
     {
@@ -618,11 +674,19 @@
     };
   mongodbatlas =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-mongodbatlas";
-      rev     = "v0.5.1";
-      version = "0.5.1";
-      sha256  = "0sl5yd1bqj79f7pj49aqh7l3fvdrbf8r7a4g7cv15qbc8g3lr1dh";
+      rev     = "v0.6.3";
+      version = "0.6.3";
+      sha256  = "030kz1ikf622n092vmmw6s3zfzw4kkvk7zk7qq443vcky1dg3ydr";
+    };
+  mso =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-mso";
+      rev     = "v0.1.1";
+      version = "0.1.1";
+      sha256  = "1bvys4r9fr3ljlxi2zwdqzqc818xqii5q00xvgjdx299490xbnxl";
     };
   mysql =
     {
@@ -634,11 +698,11 @@
     };
   ncloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-ncloud";
-      rev     = "v1.2.0";
-      version = "1.2.0";
-      sha256  = "1h2fr0ss58dr3ypqj6kw90iyji6s83sz2i85vhs5z2adjbk7h8va";
+      rev     = "v1.3.0";
+      version = "1.3.0";
+      sha256  = "09yylx51jm16rz6vldazmjlw2inq6m0a6kddllls837si8p3lahg";
     };
   netlify =
     {
@@ -650,11 +714,11 @@
     };
   newrelic =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-newrelic";
-      rev     = "v1.19.0";
-      version = "1.19.0";
-      sha256  = "0nmbgw4qyzsw8kxi7p8dy4j1lkxcz7qfs56qsvwf2w07y4qm382p";
+      rev     = "v2.1.0";
+      version = "2.1.0";
+      sha256  = "12z1a1g3hkwzhwa5i0gqlnnf031vg6lrl0hxgn1qa1r8xhv8lvba";
     };
   nixos =
     {
@@ -666,27 +730,27 @@
     };
   nomad =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-nomad";
-      rev     = "v1.4.5";
-      version = "1.4.5";
-      sha256  = "1sccm4mspjn92ky6nscsrmbb573mx53wzsvvapsf2p4119h9s30i";
+      rev     = "v1.4.9";
+      version = "1.4.9";
+      sha256  = "0rr2h17yh6qspdqpazljywspazyaf5pn42abqq1gmjam38kdc5j8";
     };
   ns1 =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-ns1";
-      rev     = "v1.8.3";
-      version = "1.8.3";
-      sha256  = "18mq6r8sw2jjvngay0zyvzlfiln8c0xb8hcrl2wcmnpqv2iinbkl";
+      rev     = "v1.8.4";
+      version = "1.8.4";
+      sha256  = "091v6fjrf09nmrywp1z0k6603m3cp7dz7fw91ng6cf89xcgvbnyh";
     };
   nsxt =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-nsxt";
-      rev     = "v2.0.0";
-      version = "2.0.0";
-      sha256  = "0fka793r0c06sz8vlxk0z7vbm6kab5xzk39r5pznkq34004r17sl";
+      rev     = "v2.1.1";
+      version = "2.1.1";
+      sha256  = "0acyg4dxk2d4g20ld9yjsqq6xmx9kfqvbp4cxasjs7is229awb7d";
     };
   null =
     {
@@ -700,21 +764,21 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-nutanix";
-      rev     = "v1.0.2";
-      version = "1.0.2";
-      sha256  = "17sgsxsh8minirks08c6gz52cf7ndn220sx4xzi6bq64yi6qw2yc";
+      rev     = "v1.1.0";
+      version = "1.1.0";
+      sha256  = "1kifqjba4yrr8rznl8lafh6q3npzsc4bc0zblgry3sgxgjlq0yfv";
     };
   oci =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-oci";
-      rev     = "v3.79.0";
-      version = "3.79.0";
-      sha256  = "11n2v537zniiv5xvhpypqrm09my8zybirvq4ly94hp69v73xj89c";
+      rev     = "v3.94.0";
+      version = "3.94.0";
+      sha256  = "13zk5dliml2aiqajjz3bx9hhllcv0znmgrw1xcsvga15sqcfbqh6";
     };
   oktaasa =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-oktaasa";
       rev     = "v1.0.0";
       version = "1.0.0";
@@ -722,11 +786,11 @@
     };
   okta =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-okta";
-      rev     = "v3.3.0";
-      version = "3.3.0";
-      sha256  = "1z557z1yagp2caf85hmcr6sddax9a5h47jja17082qmmr1qy0i07";
+      rev     = "v3.4.0";
+      version = "3.4.0";
+      sha256  = "17b22rqqzi99wrx3l8na0d832z9hb1z16mbq50q4r4da0cdfc9qh";
     };
   oneandone =
     {
@@ -748,33 +812,33 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-opennebula";
-      rev     = "v0.1.1";
-      version = "0.1.1";
-      sha256  = "048cqd89fz5xpji1w8ylg75nbzzcx1c5n89y1k0ra8d3g2208yb2";
+      rev     = "v0.2.1";
+      version = "0.2.1";
+      sha256  = "136gdxbpscm0m22l4mbn0amr78cc7cbg6skg4id877c4kf14dzxk";
     };
   openstack =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-openstack";
-      rev     = "v1.28.0";
-      version = "1.28.0";
-      sha256  = "1g2nxv312ddvkgpph17m9sh4zmy5ddj8gqwnfb3frbfbbamrgar6";
+      rev     = "v1.31.0";
+      version = "1.31.0";
+      sha256  = "0jwc3z3wn4b0inyhajprcfd8qjw5gs5nxa8kd2f6lym24qiniyp8";
     };
   opentelekomcloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-opentelekomcloud";
-      rev     = "v1.17.1";
-      version = "1.17.1";
-      sha256  = "1d4w35hpvxy5wkb6n9wrh2nfcsy0xgk6d4jbk4sy7dn44w3nkqbg";
+      rev     = "v1.19.0";
+      version = "1.19.0";
+      sha256  = "02xzkrplpmqvfqdrnvdbvcmrdg8q4wmqps78aw6hqg5n988xwa59";
     };
   opsgenie =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-opsgenie";
-      rev     = "v0.3.4";
-      version = "0.3.4";
-      sha256  = "11pbkhn7yhz2mfa01ikn7rdajl28zwxfq9g9qdf9lvkdrv88gwh0";
+      rev     = "v0.4.0";
+      version = "0.4.0";
+      sha256  = "02v2j7lm8zfgqb3k676q4glka5g7x6wb6d7r3hkmksm2kavsh3nm";
     };
   oraclepaas =
     {
@@ -786,31 +850,31 @@
     };
   ovh =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-ovh";
-      rev     = "v0.8.0";
-      version = "0.8.0";
-      sha256  = "1ww4ng8w5hm50rbxd83xzbkq8qsn04dqwpdjhs587v9d0x2vwrf1";
+      rev     = "v0.9.0";
+      version = "0.9.0";
+      sha256  = "0v9dcyrr8sr1vysyv9bqlq70jgpxcr3nsdgl5nwlajkagaml129h";
     };
   packet =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-packet";
-      rev     = "v2.9.0";
-      version = "2.9.0";
-      sha256  = "0d9r272gidkwn4zr130ml047512qq5d5d599s63blzy6m38vilha";
+      rev     = "v3.0.0";
+      version = "3.0.0";
+      sha256  = "1j10cd80iazjarci4whpc5gz69z0nlzz4ja66v3lqyx4kwws5s8x";
     };
   pagerduty =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-pagerduty";
-      rev     = "v1.7.2";
-      version = "1.7.2";
-      sha256  = "1a8g8rpn52wibrxhnvhlda7ja38vw9aadgdc8nbj7zs50x4aj3ic";
+      rev     = "v1.7.4";
+      version = "1.7.4";
+      sha256  = "1ajs5zbfggjb20pmvkh3f6p2j2fa6y25ng00na2c7vqhndp8pdy9";
     };
   panos =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-panos";
       rev     = "v1.6.2";
       version = "1.6.2";
@@ -820,17 +884,17 @@
     {
       owner   = "camptocamp";
       repo    = "terraform-provider-pass";
-      rev     = "1.2.1";
-      version = "1.2.1";
-      sha256  = "1hf5mvgz5ycp7shiy8px205d9kwswfjmclg7mlh9a55bkraffahk";
+      rev     = "v1.4.0";
+      version = "1.4.0";
+      sha256  = "0dbdjr4bdr1sdm1lx22ykyf9b5skmrkxgwra5skw6i1x3cbal2sa";
     };
   postgresql =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-postgresql";
-      rev     = "v1.6.0";
-      version = "1.6.0";
-      sha256  = "0m9x60hrry0cqx4bhmql081wjcbay3750jwzqiph5vpj9717banf";
+      rev     = "v1.7.1";
+      version = "1.7.1";
+      sha256  = "0qlz00svvbwxslp8v7bi7mx5mvnjmh2cvg33a006gh4fy5n75shy";
     };
   powerdns =
     {
@@ -840,37 +904,45 @@
       version = "1.4.0";
       sha256  = "1mfcj32v66w5gnzbrdkampydl3m9f1155vcdw8l1f2nba59irkgw";
     };
+  prismacloud =
+    {
+      owner   = "hashicorp";
+      repo    = "terraform-provider-prismacloud";
+      rev     = "v1.0.0";
+      version = "1.0.0";
+      sha256  = "1zzq9why5na69x57ia8zqbqvs5jj4p60qh55hqd2n5yjnllpz97q";
+    };
   profitbricks =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-profitbricks";
-      rev     = "v1.5.2";
-      version = "1.5.2";
-      sha256  = "0gass4gzv8axlzn5rgg35nqvd61q82k041r0sr6x6pv6j8v1ixln";
+      rev     = "v1.5.7";
+      version = "1.5.7";
+      sha256  = "0nf11m7c6ic0w4xaj3i7syzfj0ifr3libh1l7fpybfkzqgcf6rnm";
     };
   pureport =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-pureport";
-      rev     = "v1.1.8";
-      version = "1.1.8";
-      sha256  = "02vmqwjz5m5hj4zghwicjp27dxvc4qsiwj4gjsi66w6djdqnh4h1";
+      rev     = "v1.1.9";
+      version = "1.1.9";
+      sha256  = "12vdahqvzz2ywh942wq2g31g0mz3gl4x5xfsincv6zp6r4fcf1vs";
     };
   rabbitmq =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-rabbitmq";
-      rev     = "v1.3.0";
-      version = "1.3.0";
-      sha256  = "1adkbfm0p7a9i1i53bdmb34g5871rklgqkx7kzmwmk4fvv89n6g8";
+      rev     = "v1.4.0";
+      version = "1.4.0";
+      sha256  = "0vg8wi3by0v0jis54myg20hkj7853q7854x9z7p8xq33qcin01r0";
     };
   rancher2 =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-rancher2";
-      rev     = "v1.8.3";
-      version = "1.8.3";
-      sha256  = "1k2d9j17b7sssliraww6as196ihdcra1ylhg1qbynklpr0asiwna";
+      rev     = "v1.9.0";
+      version = "1.9.0";
+      sha256  = "0c5gk6hi44af6zy4pvf5wdrj0j32z1hyg1lwkvyn2ing4pz58087";
     };
   rancher =
     {
@@ -884,9 +956,9 @@
     {
       owner   = "hashicorp";
       repo    = "terraform-provider-random";
-      rev     = "v2.2.1";
-      version = "2.2.1";
-      sha256  = "1qklsxj443vsj61lwl7qf7xwgnllwcvb2yk6s0kn9g3iq63pcv30";
+      rev     = "v2.3.0";
+      version = "2.3.0";
+      sha256  = "0kb2q4xv4nrasq0z2c9q2dfywpk1978znid2kld2ljpp44yaq1jw";
     };
   rightscale =
     {
@@ -896,6 +968,14 @@
       version = "1.3.1";
       sha256  = "0abwxaghrxpahpsk6kd02fjh0rhck4xsdrzcpv629yh8ip9rzcaj";
     };
+  rubrik =
+    {
+      owner   = "terraform-providers";
+      repo    = "terraform-provider-rubrik";
+      rev     = "v0.2.0";
+      version = "0.2.0";
+      sha256  = "13dh0avd3pl57wzwrvl81aw99cbif3nkn0fhk03zdcp729kn20mf";
+    };
   rundeck =
     {
       owner   = "terraform-providers";
@@ -914,19 +994,19 @@
     };
   scaleway =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-scaleway";
-      rev     = "v1.15.0";
-      version = "1.15.0";
-      sha256  = "0bdhjrml14f5z4spkl7l305g0vdzpgama7ahngws8jhvl8yfa208";
+      rev     = "v1.16.0";
+      version = "1.16.0";
+      sha256  = "0hlph68gymr0am306v95xq373bvr8gysxgal2klcrivmh5l79jpb";
     };
   secret =
     {
       owner   = "tweag";
       repo    = "terraform-provider-secret";
-      rev     = "v1.1.1";
-      version = "1.1.1";
-      sha256  = "1pr0amzgv1i1lxniqlx8spdb73q522l7pm8a4m25hwy1kwby37sd";
+      rev     = "v1.1.2";
+      version = "1.1.2";
+      sha256  = "1y5547fmfqmz3xsfkb23r8jm4yivm8ywyhfp8zmdvzs7fzki5xm9";
     };
   segment =
     {
@@ -938,19 +1018,19 @@
     };
   selectel =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-selectel";
-      rev     = "v3.3.0";
-      version = "3.3.0";
-      sha256  = "1fs96qd2b4glk8hhn5m9r04ap679g0kf3nnhjx1a2idqwrv71gcl";
+      rev     = "v3.3.2";
+      version = "3.3.2";
+      sha256  = "1wdps596rfijgxa65s7pzhsa2p4bijygl0k24xyl4g90wn8awbfb";
     };
   signalfx =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-signalfx";
-      rev     = "v4.23.0";
-      version = "4.23.0";
-      sha256  = "1v3whvqb6nilfvw4c0xziq6yrlkl96d2cya094c7bd7wp9hzif1l";
+      rev     = "v4.23.2";
+      version = "4.23.2";
+      sha256  = "1pds4algzfh2jfm2f5jwggxrqbl5wibsix475697biq8fpwv52k2";
     };
   skytap =
     {
@@ -962,7 +1042,7 @@
     };
   softlayer =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-softlayer";
       rev     = "v0.0.1";
       version = "0.0.1";
@@ -972,25 +1052,25 @@
     {
       owner   = "carlpett";
       repo    = "terraform-provider-sops";
-      rev     = "v0.5.1";
-      version = "0.5.1";
-      sha256  = "1x32w1qw46rwa8bjhkfn6ybr1dkbdqk0prlm0bnwn3gvvj0hc7kh";
+      rev     = "v0.5.2";
+      version = "0.5.2";
+      sha256  = "18m5p55349c3j9whifnlkswhq2q8v7g581yd36vnwli1nv5r287y";
     };
   spotinst =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-spotinst";
-      rev     = "v1.17.0";
-      version = "1.17.0";
-      sha256  = "0pmbr2xdqrzkd66zv4gpyxzahs7p2m2xl5qyvqpg0apxn91z3ra7";
+      rev     = "v1.25.0";
+      version = "1.25.0";
+      sha256  = "0zhszvg5v3v6rrhqgjnacwxjmv9kc8qlvn76zsmlcxzyqmrwyjsj";
     };
   stackpath =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-stackpath";
-      rev     = "v1.3.0";
-      version = "1.3.0";
-      sha256  = "0gsr903v6fngaxm2r5h53g9yc3jpx2zccqq07rhzm9jbsfb6rlzn";
+      rev     = "v1.3.1";
+      version = "1.3.1";
+      sha256  = "1jk1znf0b5whg8jf1jqv5lqqhrlj3d9lzhfwq29my4mh7mx1qh7q";
     };
   statuscake =
     {
@@ -1002,11 +1082,11 @@
     };
   sumologic =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-sumologic";
-      rev     = "v2.0.3";
-      version = "2.0.3";
-      sha256  = "0d7xsfdfs6dj02bh90bhwsa2jgxf84df3pqmsjlmxvpv65dv4vs8";
+      rev     = "v2.1.1";
+      version = "2.1.1";
+      sha256  = "1amlhx908z1ss9sybsj290gabjx7zb2jnqhvjq0k2knnrxspi7hh";
     };
   telefonicaopencloud =
     {
@@ -1026,15 +1106,15 @@
     };
   tencentcloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-tencentcloud";
-      rev     = "v1.36.0";
-      version = "1.36.0";
-      sha256  = "1sqynm0g1al5hnxzccv8iiqcgd07ys0g828f3xfw53b6f5vzbhfr";
+      rev     = "v1.38.3";
+      version = "1.38.3";
+      sha256  = "0pimc0vzcqdzfs24xh6pmcy8ffdnxxswyqsmxgsvs6737m68a3c2";
     };
   terraform =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-terraform";
       rev     = "v1.0.2";
       version = "1.0.2";
@@ -1044,21 +1124,21 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-tfe";
-      rev     = "v0.18.0";
-      version = "0.18.0";
-      sha256  = "1cl83afm00fflsd3skynjvncid3r74fkxfznrs1v8qypcg1j79g1";
+      rev     = "v0.21.0";
+      version = "0.21.0";
+      sha256  = "083r7l0czgq2ilrfp2mvwpj1xhg8zcdl6inizy0hz6kf4hv5faga";
     };
   tls =
     {
       owner   = "hashicorp";
       repo    = "terraform-provider-tls";
-      rev     = "v2.1.1";
-      version = "2.1.1";
-      sha256  = "1qsx540pjcq4ra034q2dwnw5nmzab5h1c3vm20ppg5dkhhyiizq8";
+      rev     = "v2.2.0";
+      version = "2.2.0";
+      sha256  = "1aab38009qhcjq9bjqi5n8nndywiv53349h8xv3q7f1h5vdj08ss";
     };
   triton =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-triton";
       rev     = "v0.7.0";
       version = "0.7.0";
@@ -1066,15 +1146,15 @@
     };
   turbot =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-turbot";
-      rev     = "v1.3.0";
-      version = "1.3.0";
-      sha256  = "0z56s3kmx84raiwiny9jing8ac9msfd5vk8va24k8czwj2v5gb0f";
+      rev     = "v1.6.0";
+      version = "1.6.0";
+      sha256  = "1z8p6b4dmxiybi8jaxhnsjgxlv178223927kx9w3na073chw56lr";
     };
   ucloud =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-ucloud";
       rev     = "v1.20.0";
       version = "1.20.0";
@@ -1084,37 +1164,37 @@
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-ultradns";
-      rev     = "v0.1.0";
-      version = "0.1.0";
-      sha256  = "0bq2y6bxdax7qnmq6vxh8pz9sqy1r3m05dv7q5dbv2xvba1b88hj";
+      rev     = "v0.1.1";
+      version = "0.1.1";
+      sha256  = "04nxgzbw8lc5k6k2q2rzz6pz0cdiwaw9ipqg7y72w9wqdaaim5c8";
     };
   vault =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-vault";
-      rev     = "v2.11.0";
-      version = "2.11.0";
-      sha256  = "1yzakc7jp0rs9axnfdqw409asrbjhq0qa7xn4xzpi7m94g1ii12d";
+      rev     = "v2.14.0";
+      version = "2.14.0";
+      sha256  = "0wav8jzwrgh6xxs0jc34579nhpcv1a0qkvjh02bp3l5lxh34irh9";
     };
   vcd =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-vcd";
-      rev     = "v2.8.0";
-      version = "2.8.0";
-      sha256  = "0myj5a9mrh7vg6h3gk5f0wsdp6832nz0z10h184107sdchpv253n";
+      rev     = "v2.9.0";
+      version = "2.9.0";
+      sha256  = "0cap62kaawds48i81qkspvn4qzqhbyyn1m3w02nwaps3msdy0cjm";
     };
   venafi =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-venafi";
-      rev     = "v0.9.2";
-      version = "0.9.2";
-      sha256  = "06nk5c7lxs8fc04sz97lc3yk1zk1b9phkzw6fj9fnmpgaak87bj9";
+      rev     = "v0.9.3";
+      version = "0.9.3";
+      sha256  = "0v38cmlx4n26ig58rps9v38y2f6p81wcvj7n2jza2hf3s3krjq4j";
     };
   vra7 =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-vra7";
       rev     = "v1.0.1";
       version = "1.0.1";
@@ -1122,42 +1202,42 @@
     };
   vsphere =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-vsphere";
-      rev     = "v1.18.3";
-      version = "1.18.3";
-      sha256  = "1cvfmkckigi80cvv826m0d8wzd98qny0r5nqpl7nkzz5kybkb5qp";
+      rev     = "v1.24.0";
+      version = "1.24.0";
+      sha256  = "0pbm78hvl12l2iv78sbmwhaj0w35jk8cxnpmch7n716fx69hp5bx";
     };
   vthunder =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-vthunder";
-      rev     = "v0.1.0";
-      version = "0.1.0";
-      sha256  = "1mw55g0kjgp300p6y4s8wc91fgfxjm0cbszfzgbc8ca4b00j8cc2";
+      rev     = "v0.4.0";
+      version = "0.4.0";
+      sha256  = "0g827pf6h4nqbm8vmncpdrg1yyc8a8y6lpnx28yn23m0hkpi77wj";
     };
   vultr =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-vultr";
-      rev     = "v1.3.0";
-      version = "1.3.0";
-      sha256  = "0swc2fvp83d6w0cqvyxs346c756wr48xbn8m8jqkmma5s4ab2y4k";
+      rev     = "v1.3.2";
+      version = "1.3.2";
+      sha256  = "0lx9xkm6a2vam12dvaccsh4bjqrwc165lsajkx4mnid1xkahi0m9";
     };
   wavefront =
     {
-      owner   = "terraform-providers";
+      owner   = "hashicorp";
       repo    = "terraform-provider-wavefront";
-      rev     = "v2.3.0";
-      version = "2.3.0";
-      sha256  = "0aci96852bd4y8bi9y68p550jiji0c69kiw4zhf9qfld0sjz44j2";
+      rev     = "v2.3.1";
+      version = "2.3.1";
+      sha256  = "19ff8xid5b1ilhdq8rww3gzgfa395zrrkadckc1sdi9jqxzf3zhk";
     };
   yandex =
     {
       owner   = "terraform-providers";
       repo    = "terraform-provider-yandex";
-      rev     = "v0.40.0";
-      version = "0.40.0";
-      sha256  = "0dymhdrdm00m9xn4xka3zbvjqnckhl06vz5zm6rqivkmw8m2q0mz";
+      rev     = "v0.43.0";
+      version = "0.43.0";
+      sha256  = "0af4f1823g87j7jx5cs732j959gmmyykhnzfa4l6hj95arya195s";
     };
 }

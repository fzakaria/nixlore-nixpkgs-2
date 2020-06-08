From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] relpipe: 0.16 -> 0.17.1
Date: Mon, 08 Jun 2020 05:38:17 +0000
Message-ID: <89787.patch.4cf72af7c6eb@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787/commits/4cf72af7c6eb98d04ef531b4e30d83fb8fadd7e6
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a couple of the utilities. I don't have a setup for testing the
JACK tools though.
---
 pkgs/tools/text/relpipe/default.nix | 71 +++++++++++++++--------------
 1 file changed, 38 insertions(+), 33 deletions(-)

diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
index e75178b5dbf3..a8e5b994d9b4 100644
--- a/pkgs/tools/text/relpipe/default.nix
+++ b/pkgs/tools/text/relpipe/default.nix
@@ -5,7 +5,7 @@ let
   mkRelPipe = { pname, hash, deps }:
     stdenv.mkDerivation rec {
       name = "relpipe-${pname}";
-      version = "0.16";
+      version = "0.17.1";
 
       src = fetchhg {
         url = "https://hg.globalcode.info/relpipe/relpipe-${pname}.cpp";
@@ -36,152 +36,157 @@ let
   # from following it strictly.
   lib-common = mkRelPipe {
     pname = "lib-common";
-    hash = "1g0ygs8k6ydxmkhncd1xpsm4yxcy90pja0iddywlgvd5jcmkjznj";
+    hash = "18s6nq0n1vn12p1akar12ki18fjp0s3y9vzs87wcdj3dk7v4z7dx";
     deps = [];
   };
   lib-reader = mkRelPipe {
     pname = "lib-reader";
-    hash = "09qq16bmj2im5509yar1slqgwfy7s6anq7k7xmjq9ffng53f9sdk";
+    hash = "02zpd0bmzh30rki7cxjjcxpj5j5l8jsdk6i07x9vgp0d4hlhlmxl";
     deps = [ lib-common ];
   };
   lib-writer = mkRelPipe {
     pname = "lib-writer";
-    hash = "1hvazfg42808zjik4ma27d560f43d94dcpr1z9i0bz07kmvfwald";
+    hash = "02nykm924v97mib44skafj8nr1qkk8r1lfcwz4p27vahfjj9q9d0";
     deps = [ lib-common ];
   };
   lib-cli = mkRelPipe {
     pname = "lib-cli";
-    hash = "1clg2sapjwvf04njfl0g5gg0bj18w4rdcxqf6c04hnc766d1ii3h";
+    hash = "1657sl6kfra5z69b9pp1pzx2glsmz8nfnjgrmvnpnxw7dvl72wiz";
     deps = [];
   };
   lib-xmlwriter = mkRelPipe {
     pname = "lib-xmlwriter";
-    hash = "03knmfq9zhxlh1nw0q6clfyr9bgcx9xpcr35rb60l7lpmz6rd998";
+    hash = "0rhviihy1cvbynpjpr6fdnlp12dcndidqfr589r21ykrrkmddg43";
     deps = [];
   };
 
   in-fstab = mkRelPipe {
     pname = "in-fstab";
-    hash = "04b8byrz0zmhw81r6595nmxb62z1p7iy1y295xk0l1in9959l940";
+    hash = "1ql13xlvjs578scnn48pj1bbs27yr4kiffd3fhnvmin2f0564yz4";
     deps = [ lib-cli lib-common lib-writer ];
   };
   in-cli = mkRelPipe {
     pname = "in-cli";
-    hash = "1fvmdbcb0fz055345w6ynydcnnajrd3080rxwz8iz6n5pyh21ipr";
+    hash = "13hjg6vb6pp9n42pmdj2k69j7xcq9hnp2h0c7ckxchsb3dc78702";
     deps = [ lib-cli lib-common lib-writer ];
   };
   in-xml = mkRelPipe {
     pname = "in-xml";
-    hash = "0qcm9p7z0c4gkc6hcxbk21b5srzyl8a9f72bxjsgy0f701l4l6hi";
+    hash = "1liwy179yr1qb031rci965359q1s3fh4gw42xf7jb8mz13ksgk14";
     deps = [ lib-cli lib-common lib-writer xercesc ];
   };
   in-xmltable = mkRelPipe {
     pname = "in-xmltable";
-    hash = "08jyrlml3x8rxw2r0my69kq384xqqda17sy7sip0fdswdzh5jxih";
+    hash = "19wafsihvy4gzv6ahmsdlklnggn5ijyqs5nwcrwcmn4dg6p5sccy";
     deps = [ lib-cli lib-common lib-writer libxmlxx ];
   };
   in-csv = mkRelPipe {
     pname = "in-csv";
-    hash = "1jzhypwank5aza2zvy130jvqhazkakpaifhd4p7k2g7lr6vbhyir";
+    hash = "1pphcycr0ws8wcia9bz4p4kc67mcgqwracvpbppi2lkqsdhqdzqk";
     deps = [ lib-cli lib-common lib-writer ];
   };
   in-recfile = mkRelPipe {
     pname = "in-recfile";
-    hash = "069bq4awxqih8zdbiypcrhh7zj16zb12ynpljw5axri230lml04n";
+    hash = "1ivgfvw9lv4788wzbf16mfp9qkmgdifxz3dsalw4zrvdih72vbx3";
     deps = [ lib-cli lib-common lib-writer ];
   };
   in-filesystem = mkRelPipe {
     pname = "in-filesystem";
-    hash = "0hsjwhq5p85z51qkk35j9szm7amnfgz9yxgqganr5xykhaclkm2n";
+    hash = "1lwy08yvq2bgxz1wzpd0ibhhpf3rj4xsw0lb1j5i3xich4cqsblj";
     deps = [ lib-cli lib-common lib-writer ];
   };
   in-jack = mkRelPipe {
     pname = "in-jack";
-    hash = "0l9cz9i19wxa8ks45h52r0vgrcab6ibvvkpn2fnazy07yz5cz55b";
+    hash = "1mfj1xym0jcckcbdqlgn9gmh143z06iykfpakwp3ihc0djsk2ml5";
     deps = [ lib-cli lib-common lib-writer libjack2 ];
   };
 
   tr-cut = mkRelPipe {
     pname = "tr-cut";
-    hash = "1cg1lmby2fpxdmwig8raf1jhcpr2374xkbic76jl3pcmmrw41zpq";
+    hash = "0ikw34irv10mgngipv1i0ha670lg695srj3mgvn23z9w1z2pjsy7";
     deps = [ lib-cli lib-common lib-reader lib-writer ];
   };
   tr-grep = mkRelPipe {
     pname = "tr-grep";
-    hash = "0n7mkpw9q3ymmpv32fdjx8hd5wzh7q6ng2bzxvf9wh1b68f26ys2";
+    hash = "0cndlwmq34b9yh4i1wpf1x8yj6mqqjq7yxh01jp6p5mm10cbyymi";
     deps = [ lib-cli lib-common lib-reader lib-writer ];
   };
   tr-sed = mkRelPipe {
     pname = "tr-sed";
-    hash = "00vpbh6hfcrszv3xh8pla2grjyddc6dcwwlpj2d9mc133pcgv52z";
+    hash = "1wbw5hpich788gmsy8xfpjrmi4clx1km6wrf4w0qh72vl7w64b40";
     deps = [ lib-cli lib-common lib-reader lib-writer ];
   };
   tr-awk = mkRelPipe {
     pname = "tr-awk";
-    hash = "1q833x29ygfbw5xpqbfdj03nbl5iaqk72blkn5nc35zqag811nan";
+    hash = "1bp5wmkikmj8fwmggkjb9ka4yii1qiwy1322z4qk31xx6ma6mz17";
     deps = [ lib-cli lib-common lib-reader lib-writer ];
   };
-  tr-guile = mkRelPipe {
-    pname = "tr-guile";
-    hash = "0aj5v8z07gzfs15gm3216fgb18bf36z6yh01n56mhpr9i7qwwp0q";
+  tr-scheme = mkRelPipe {
+    pname = "tr-scheme";
+    hash = "1s51z7r46gqa71i66yxkymh95djxgll6g26xhigq7z19xhgdnpdh";
     deps = [ lib-cli lib-common lib-reader lib-writer guile_2_2 ];
   };
   tr-sql = mkRelPipe {
     pname = "tr-sql";
-    hash = "0jxmdvfsc27644ra6xyh3b1bfa0h5z831a9riw8fxrdi4d2rv5cn";
+    hash = "0pivc1q9hvvai52d5xzfqlvbv1s4m3y7p6bj3pyb7kn38ga66fa3";
     deps = [ lib-cli lib-common lib-reader lib-writer unixODBC ];
   };
   tr-python = mkRelPipe {
     pname = "tr-python";
-    hash = "0vkhk8zfimzvzfq42q4b9pf204r19j3y49pf5x4cs1qhqzyvzj4s";
+    hash = "1yq1v3i2nks45rlkld57h03ii6szfa8qim5pvh2f16ziql3xmyx4";
     deps = [ lib-cli lib-common lib-reader lib-writer python36 ];
   };
   tr-validator = mkRelPipe {
     pname = "tr-validator";
-    hash = "0qs892ja6r1cnf1yc9x79lahnqjh58c0csz9gwdfc9y7hp8ry4ps";
+    hash = "0ac6c907aqfnmm3q3b3lcspfd430gjhzajgxay0syli5k4s1zkcc";
     deps = [ lib-cli lib-common lib-reader lib-writer ];
   };
 
   out-nullbyte = mkRelPipe {
     pname = "out-nullbyte";
-    hash = "0lc69vnphdwpkni1yg6d3qlg3mxx626vl8z133nj9gs5z7x3zax8";
+    hash = "1nq2icfs0rxzp1vdhl9nimg5cj8w478nzkyq2d9mnq79gkrdag04";
     deps = [ lib-cli lib-common lib-reader ];
   };
   out-ods = mkRelPipe {
     pname = "out-ods";
-    hash = "0n3imgvid07h82sxifbvsv3gi89p4pv78kf73g2x4yifbqckybc5";
+    hash = "0i12w8cbz485v9hymhn8vxxj24cwpa0r59y2hl6m0v7mn50gnrfd";
     deps = [ lib-cli lib-common lib-reader lib-xmlwriter ];
   };
   out-tabular = mkRelPipe {
     pname = "out-tabular";
-    hash = "0jkj8mn32gd5ckmjp76c68ik4j0md6qbvbff59wghfpy7n69y7fh";
+    hash = "1idvndyvq6i5wjii14pbphn79fpc6hl28qgksxyda77l2qfynnb7";
     deps = [ lib-cli lib-common lib-reader ];
   };
   out-xml = mkRelPipe {
     pname = "out-xml";
-    hash = "1m3glydgfyx74caj9igfiry5k6lb3mdf57aw41mwq4s4hihqgfk4";
+    hash = "0rc0xnc4g3wpqhdc6lfb1sagb1vl4yzvh2hd6q96jk45y037qs0c";
     deps = [ lib-cli lib-common lib-reader lib-xmlwriter ];
   };
   out-csv = mkRelPipe {
     pname = "out-csv";
-    hash = "0p0piafdin8n1kdbjlwvygy49ml6rjh13v44k8az954vybg2zfp9";
+    hash = "1aci7y5vfi6q6s3mqw6yzavvxjhrsinsv9qixqdgbczp3lcl3bj7";
     deps = [ lib-cli lib-common lib-reader ];
   };
   out-asn1 = mkRelPipe {
     pname = "out-asn1";
-    hash = "16a8n65q5f9kwsbcpx88crrg7bz4j3aysx2g5if3k3f7vgxb2x7k";
+    hash = "01iazvr8qq0nbnap56zs18c3wpxaldkcffxfsp0ii6khv90yy8ka";
     deps = [ lib-cli lib-common lib-reader ];
   };
   out-recfile = mkRelPipe {
     pname = "out-recfile";
-    hash = "0kd2jd0xr1cffcjw048lf2hlb2s8ki3g6iarsnsvfrvlrzb6a0d4";
+    hash = "1d9d25w0p8vlsa5n5x3k8kb9pms06r1vwanwxx45k09l2msvw7c9";
     deps = [ lib-cli lib-common lib-reader ];
   };
+  out-jack = mkRelPipe {
+    pname = "out-jack";
+    hash = "16q9ck2qwyy8f7yqcaab1dicwav325cmajqah9q89xrlkjx3mq2j";
+    deps = [ lib-cli lib-common lib-reader libjack2 ];
+  };
 in symlinkJoin {
   name = "relpipe";
   paths = [
     in-fstab in-cli in-xml in-xmltable in-csv in-recfile in-filesystem in-jack
-    tr-cut tr-grep tr-sed tr-awk tr-guile tr-sql tr-python tr-validator
-    out-nullbyte out-ods out-tabular out-xml out-csv out-asn1 out-recfile
+    tr-cut tr-grep tr-sed tr-awk tr-scheme tr-sql tr-python tr-validator
+    out-nullbyte out-ods out-tabular out-xml out-csv out-asn1 out-recfile out-jack
   ];
 }

From: "Nuno Alves" <nuno.alves02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: add missing plugin types
Date: Sat, 12 Aug 2023 09:39:38 +0000
Message-ID: <248696.patch.036752a6dc36@nixpkgs.nixlore.dev>
In-Reply-To: <248696@nixpkgs.nixlore.dev>
References: <248696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248696/commits/036752a6dc365faa61efa77b09a19b98c1d99c6f
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/moodle/default.nix | 77 ++++++++++++++++++++----
 1 file changed, 65 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 0ab0d0f7db29..77a3d7165763 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -9,6 +9,69 @@ let
     (p: if (lib.toInt p) < 10 then (lib.concatStrings ["0" p]) else p)
     versionParts);
 
+  # Reference: https://docs.moodle.org/dev/Plugin_types
+  pluginDirs = {
+    mod = "mod";
+    antivirus = "lib/antivirus";
+    assignsubmission = "mod/assign/submission";
+    assignfeedback = "mod/assign/feedback";
+    booktool = "mod/book/tool";
+    customfield = "customfield/field";
+    datafield = "mod/data/field";
+    datapreset = "mod/data/preset";
+    ltisource = "mod/lti/source";
+    fileconverter = "files/converter";
+    ltiservice = "mod/lti/service";
+    mlbackend = "lib/mlbackend";
+    forumreport = "mod/forum/report";
+    quiz = "mod/quiz/report";
+    quizaccess = "mod/quiz/accessrule";
+    scormreport = "mod/scorm/report";
+    workshopform = "mod/workshop/form";
+    workshopallocation = "mod/workshop/allocation";
+    workshopeval = "mod/workshop/eval";
+    block = "blocks";
+    qtype = "question/type";
+    qbehaviour = "question/behaviour";
+    qformat = "question/format";
+    filter = "filter";
+    editor = "lib/editor";
+    atto = "lib/editor/atto/plugins";
+    tinymce = "lib/editor/tinymce/plugins";
+    enrol = "enrol";
+    auth = "auth";
+    tool = "admin/tool";
+    logstore = "admin/tool/log/store";
+    availability = "availability/condition";
+    calendartype = "calendar/type";
+    message = "message/output";
+    format = "course/format";
+    dataformat = "dataformat";
+    profilefield = "user/profile/field";
+    report = "report";
+    # coursereport = "course/report"; # Moved to /report
+    gradeexport = "grade/export";
+    gradeimport = "grade/import";
+    gradereport = "grade/report";
+    gradingform = "grade/grading/form";
+    mnetservice = "mnet/service";
+    webservice = "webservice";
+    repository = "repository";
+    portfolio = "portfolio";
+    search = "search/engine";
+    media = "media/player";
+    plagiarism = "plagiarism";
+    cachestore = "cache/stores";
+    cachelock = "cache/locks";
+    theme = "theme";
+    local = "local";
+    # assignment = "mod/assignment/type"; # Deprecated
+    # report = "admin/report"; # Moved to /report
+    contenttype = "contentbank/contenttype";
+    h5plib = "h5p/h5plib";
+    qbank = "question/bank";
+  };
+
 in stdenv.mkDerivation rec {
   pname = "moodle";
   inherit version;
@@ -33,18 +96,8 @@ in stdenv.mkDerivation rec {
 
     ${lib.concatStringsSep "\n" (map (p:
       let
-        dir = if p.pluginType == "mod" then
-          "mod"
-        else if p.pluginType == "theme" then
-          "theme"
-        else if p.pluginType == "block" then
-          "blocks"
-        else if p.pluginType == "question" then
-          "question/type"
-        else if p.pluginType == "course" then
-          "course/format"
-        else if p.pluginType == "report" then
-          "admin/report"
+        dir = if (lib.hasAttr p.pluginType pluginDirs) then
+          pluginDirs.${p.pluginType}
         else
           throw "unknown moodle plugin type";
         # we have to copy it, because the plugins have refrences to .. inside

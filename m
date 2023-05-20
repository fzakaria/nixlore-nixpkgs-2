From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gnucash: fix finance-quote-wrapper exec
Date: Sat, 20 May 2023 16:39:39 +0000
Message-ID: <233047.patch.81f5b562217c@nixpkgs.nixlore.dev>
In-Reply-To: <233047@nixpkgs.nixlore.dev>
References: <233047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233047/commits/81f5b562217cef61bc55baed5fa141147fc9c0a9
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/gnucash/0004-exec-fq-wrapper.patch        | 12 +++++++++---
 pkgs/applications/office/gnucash/default.nix         |  2 +-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/gnucash/0004-exec-fq-wrapper.patch b/pkgs/applications/office/gnucash/0004-exec-fq-wrapper.patch
index e18337c74226..e2b81538046b 100644
--- a/pkgs/applications/office/gnucash/0004-exec-fq-wrapper.patch
+++ b/pkgs/applications/office/gnucash/0004-exec-fq-wrapper.patch
@@ -1,5 +1,5 @@
 diff --git a/libgnucash/app-utils/gnc-quotes.cpp b/libgnucash/app-utils/gnc-quotes.cpp
-index 3003fca71f..e01cb10b50 100644
+index 3003fca71f..2f2b1398e1 100644
 --- a/libgnucash/app-utils/gnc-quotes.cpp
 +++ b/libgnucash/app-utils/gnc-quotes.cpp
 @@ -122,7 +122,6 @@ private:
@@ -10,7 +10,7 @@ index 3003fca71f..e01cb10b50 100644
      std::string c_fq_wrapper;
      std::string m_version;
      StrVec m_sources;
-@@ -145,7 +144,6 @@ static std::string parse_quotesource_error(const std::string& line);
+@@ -145,13 +144,12 @@ static std::string parse_quotesource_error(const std::string& line);
  static const std::string empty_string{};
  
  GncFQQuoteSource::GncFQQuoteSource() :
@@ -18,6 +18,13 @@ index 3003fca71f..e01cb10b50 100644
  m_version{}, m_sources{}, m_api_key{}
  {
      char *bindir = gnc_path_get_bindir();
+     c_fq_wrapper = std::string(bindir) + "/finance-quote-wrapper";
+     g_free(bindir);
+-    StrVec args{"-w", c_fq_wrapper, "-v"};
++    StrVec args{"-v"};
+     auto [rv, sources, errors] = run_cmd(args, empty_string);
+     if (rv)
+     {
 @@ -197,7 +195,7 @@ m_version{}, m_sources{}, m_api_key{}
  QuoteResult
  GncFQQuoteSource::get_quotes(const std::string& json_str) const
@@ -43,4 +50,3 @@ index 3003fca71f..e01cb10b50 100644
  				bp::std_out > out_buf,
  				bp::std_err > err_buf,
  				bp::std_in < input_buf,
-
diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
index 64a02e811167..f80467d827d7 100644
--- a/pkgs/applications/office/gnucash/default.nix
+++ b/pkgs/applications/office/gnucash/default.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
       - Financial Calculations
     '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ domenkozar AndersonTorres rski ];
+    maintainers = with maintainers; [ domenkozar AndersonTorres rski nevivurn ];
     platforms = platforms.unix;
   };
 }

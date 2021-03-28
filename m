From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.32-39 -> 2.32-40
Date: Sun, 28 Mar 2021 06:06:38 +0000
Message-ID: <117858.c808853053@nixpkgs.nixlore.dev>
In-Reply-To: <117858@nixpkgs.nixlore.dev>
References: <117858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117858#issuecomment-808853053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recreated the archive and diffed them ``zdiff -u 2.32-master.patch.gz*``:

Is this expected?

```diff
--- /dev/fd/5	2021-03-28 08:05:54.136730618 +0200
+++ -	2021-03-28 08:05:54.145194553 +0200
@@ -255,20 +255,20 @@
 -      printf ("call 1 returned: %s\n", s);
 -      result = 1;
 -    }
--
--  bind_textdomain_codeset ("codeset", "UTF-8");
 +  TEST_COMPARE_STRING (gettext ("cheese"), "K\344se");
  
-   /* Here we expect output in UTF-8.  */
++  /* Here we expect output in UTF-8.  */
+   bind_textdomain_codeset ("codeset", "UTF-8");
++  TEST_COMPARE_STRING (gettext ("cheese"), "K\303\244se");
+ 
+-  /* Here we expect output in UTF-8.  */
 -  s = gettext ("cheese");
 -  if (strcmp (s, "K\303\244se"))
 -    {
 -      printf ("call 2 returned: %s\n", s);
 -      result = 1;
 -    }
-+  bind_textdomain_codeset ("codeset", "UTF-8");
-+  TEST_COMPARE_STRING (gettext ("cheese"), "K\303\244se");
- 
+-
 -  return result;
 +  /* `a with umlaut' is transliterated to `ae'.  */
 +  bind_textdomain_codeset ("codeset", "ASCII//TRANSLIT");
@@ -4243,6 +4243,11 @@
 -  _Unwind_Exception_Cleanup_Fn exception_cleanup;
 -  _Unwind_Word private_1;
 -  _Unwind_Word private_2;
+-
+-  /* @@@ The IA-64 ABI says that this structure must be double-word aligned.
+-     Taking that literally does not make much sense generically.  Instead we
+-     provide the maximum alignment required by any type for the machine.  */
+-} __attribute__((__aligned__));
 +  union
 +  {
 +    struct
@@ -4252,11 +4257,7 @@
 +      _Unwind_Word private_1;
 +      _Unwind_Word private_2;
 +    };
- 
--  /* @@@ The IA-64 ABI says that this structure must be double-word aligned.
--     Taking that literally does not make much sense generically.  Instead we
--     provide the maximum alignment required by any type for the machine.  */
--} __attribute__((__aligned__));
++
 +    /* The IA-64 ABI says that this structure must be double-word aligned.  */
 +    _Unwind_Word unwind_exception_align[2]
 +      __attribute__ ((__aligned__ (2 * sizeof (_Unwind_Word))));
```

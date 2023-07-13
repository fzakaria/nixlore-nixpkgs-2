From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl5.36.0-XML-LibXML test failures on `staging`
Date: Thu, 13 Jul 2023 07:04:55 +0000
Message-ID: <243214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered [here](https://github.com/NixOS/nixpkgs/pull/242723#issuecomment-1630357794).  Failure bisects to f4dc0763b8b4010efac145d06aa1b4c8138f9c47 https://github.com/NixOS/nixpkgs/issues/243214#issuecomment-1634054169

I'm seeing this as well:

```
perl5.36.0-XML-LibXML> check flags: SHELL=/nix/store/0fji6pv73y13bbylpm0kzv1k0rxwhkiq-bash-5.2-p15/bin/bash VERBOSE=y test
perl5.36.0-XML-LibXML> "/nix/store/fb44qnc3kxyzyq4m1df3kw6xaa6q24b7-perl-5.36.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- LibXML.bs blib/arch/auto/XML/LibXML/LibXML.bs 644
perl5.36.0-XML-LibXML> PERL_DL_NONLAZY=1 "/nix/store/fb44qnc3kxyzyq4m1df3kw6xaa6q24b7-perl-5.36.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
perl5.36.0-XML-LibXML> t/00-report-prereqs.t .............................. #
perl5.36.0-XML-LibXML> # Versions for all modules listed in MYMETA.json (including optional ones):
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> # === Configure Requires ===
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> #     Module               Want     Have
perl5.36.0-XML-LibXML> #     -------------------- ---- --------
perl5.36.0-XML-LibXML> #     Alien::Base::Wrapper  any     2.37
perl5.36.0-XML-LibXML> #     Alien::Libxml2       0.14     0.17
perl5.36.0-XML-LibXML> #     Config                any 5.036000
perl5.36.0-XML-LibXML> #     ExtUtils::MakeMaker   any     7.64
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> # === Build Requires ===
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> #     Module              Want Have
perl5.36.0-XML-LibXML> #     ------------------- ---- ----
perl5.36.0-XML-LibXML> #     ExtUtils::MakeMaker  any 7.64
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> # === Test Requires ===
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> #     Module       Want     Have
perl5.36.0-XML-LibXML> #     ------------ ---- --------
perl5.36.0-XML-LibXML> #     Config        any 5.036000
perl5.36.0-XML-LibXML> #     Errno         any     1.36
perl5.36.0-XML-LibXML> #     IO::File      any     1.48
perl5.36.0-XML-LibXML> #     IO::Handle    any     1.48
perl5.36.0-XML-LibXML> #     POSIX         any     2.03
perl5.36.0-XML-LibXML> #     Scalar::Util  any     1.62
perl5.36.0-XML-LibXML> #     Test::More    any 1.302190
perl5.36.0-XML-LibXML> #     locale        any     1.10
perl5.36.0-XML-LibXML> #     utf8          any     1.24
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> # === Runtime Requires ===
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> #     Module                    Want  Have
perl5.36.0-XML-LibXML> #     ------------------------- ---- -----
perl5.36.0-XML-LibXML> #     Carp                       any  1.52
perl5.36.0-XML-LibXML> #     DynaLoader                 any  1.52
perl5.36.0-XML-LibXML> #     Encode                     any  3.17
perl5.36.0-XML-LibXML> #     Exporter                  5.57  5.77
perl5.36.0-XML-LibXML> #     IO::Handle                 any  1.48
perl5.36.0-XML-LibXML> #     Scalar::Util               any  1.62
perl5.36.0-XML-LibXML> #     Tie::Hash                  any  1.06
perl5.36.0-XML-LibXML> #     XML::NamespaceSupport     1.07  1.12
perl5.36.0-XML-LibXML> #     XML::SAX                  0.11  1.02
perl5.36.0-XML-LibXML> #     XML::SAX::Base             any  1.09
perl5.36.0-XML-LibXML> #     XML::SAX::DocumentLocator  any undef
perl5.36.0-XML-LibXML> #     XML::SAX::Exception        any  1.09
perl5.36.0-XML-LibXML> #     base                       any  2.27
perl5.36.0-XML-LibXML> #     constant                   any  1.33
perl5.36.0-XML-LibXML> #     overload                   any  1.35
perl5.36.0-XML-LibXML> #     parent                     any 0.238
perl5.36.0-XML-LibXML> #     strict                     any  1.12
perl5.36.0-XML-LibXML> #     vars                       any  1.05
perl5.36.0-XML-LibXML> #     warnings                   any  1.58
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> t/00-report-prereqs.t .............................. ok
perl5.36.0-XML-LibXML> t/01basic.t ........................................ 1/3 #
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> # Compiled against libxml2 version: 21104
perl5.36.0-XML-LibXML> # Running libxml2 version:          21104
perl5.36.0-XML-LibXML> #
perl5.36.0-XML-LibXML> t/01basic.t ........................................ ok
perl5.36.0-XML-LibXML> t/02parse.t ........................................ ok
perl5.36.0-XML-LibXML> t/03doc.t .......................................... ok
perl5.36.0-XML-LibXML> t/04node.t ......................................... ok
perl5.36.0-XML-LibXML> t/05text.t ......................................... ok
perl5.36.0-XML-LibXML> t/06elements.t ..................................... ok
perl5.36.0-XML-LibXML> t/07dtd.t .......................................... ok
perl5.36.0-XML-LibXML> t/08findnodes.t .................................... ok
perl5.36.0-XML-LibXML> t/09xpath.t ........................................ ok
perl5.36.0-XML-LibXML> t/10ns.t ........................................... ok
perl5.36.0-XML-LibXML> t/11memory.t ....................................... skipped: These tests are for authors only!
perl5.36.0-XML-LibXML> t/12html.t ......................................... ok
perl5.36.0-XML-LibXML> t/13dtd.t .......................................... ok
perl5.36.0-XML-LibXML> t/14sax.t .......................................... ok
perl5.36.0-XML-LibXML> t/15nodelist.t ..................................... ok
perl5.36.0-XML-LibXML> t/16docnodes.t ..................................... ok
perl5.36.0-XML-LibXML> t/17callbacks.t .................................... ok
perl5.36.0-XML-LibXML> t/18docfree.t ...................................... ok
perl5.36.0-XML-LibXML> t/19die_on_invalid_utf8_rt_58848.t ................. ok
perl5.36.0-XML-LibXML> t/19encoding.t ..................................... ok
perl5.36.0-XML-LibXML> t/20extras.t ....................................... ok
perl5.36.0-XML-LibXML> t/21catalog.t ...................................... ok
perl5.36.0-XML-LibXML> t/23rawfunctions.t ................................. ok
perl5.36.0-XML-LibXML> t/24c14n.t ......................................... ok
perl5.36.0-XML-LibXML> t/25relaxng.t ...................................... ok
perl5.36.0-XML-LibXML> t/26schema.t ....................................... ok
perl5.36.0-XML-LibXML> t/27new_callbacks_simple.t ......................... ok
perl5.36.0-XML-LibXML> t/28new_callbacks_multiple.t ....................... ok
perl5.36.0-XML-LibXML> t/29id.t ........................................... ok
perl5.36.0-XML-LibXML> t/30keep_blanks.t .................................. ok
perl5.36.0-XML-LibXML> t/30xpathcontext.t ................................. ok
perl5.36.0-XML-LibXML> t/31xpc_functions.t ................................ ok
perl5.36.0-XML-LibXML> t/32xpc_variables.t ................................ ok
perl5.36.0-XML-LibXML> t/35huge_mode.t .................................... 1/5
perl5.36.0-XML-LibXML> #   Failed test 'exception thrown during parse'
perl5.36.0-XML-LibXML> #   at t/35huge_mode.t line 58.
perl5.36.0-XML-LibXML> #          got: ''
perl5.36.0-XML-LibXML> #     expected: anything else
perl5.36.0-XML-LibXML> #   Failed test 'exception refers to entity reference loop'
perl5.36.0-XML-LibXML> #   at t/35huge_mode.t line 60.
perl5.36.0-XML-LibXML> #                   ''
perl5.36.0-XML-LibXML> #     doesn't match '(?^si:entity.*loop)'
perl5.36.0-XML-LibXML> # Looks like you failed 2 tests of 5.
perl5.36.0-XML-LibXML> t/35huge_mode.t .................................... Dubious, test returned 2 (wstat 512, 0x200)
perl5.36.0-XML-LibXML> Failed 2/5 subtests
perl5.36.0-XML-LibXML> t/40reader.t ....................................... ok
perl5.36.0-XML-LibXML> t/40reader_mem_error.t ............................. ok
perl5.36.0-XML-LibXML> t/41xinclude.t ..................................... ok
perl5.36.0-XML-LibXML> t/42common.t ....................................... ok
perl5.36.0-XML-LibXML> t/43options.t ...................................... ok
perl5.36.0-XML-LibXML> t/44extent.t ....................................... ok
perl5.36.0-XML-LibXML> t/45regex.t ........................................ ok
perl5.36.0-XML-LibXML> t/46err_column.t ................................... ok
perl5.36.0-XML-LibXML> t/47load_xml_callbacks.t ........................... ok
perl5.36.0-XML-LibXML> t/48_gh_pr63_detect_undef_values.t ................. ok
perl5.36.0-XML-LibXML> t/48_memleak_rt_83744.t ............................ skipped: Test::LeakTrace is required for memory leak tests.
perl5.36.0-XML-LibXML> t/48_reader_undef_warning_on_empty_str_rt106830.t .. ok
perl5.36.0-XML-LibXML> t/48_removeChild_crashes_rt_80395.t ................ ok
perl5.36.0-XML-LibXML> t/48_replaceNode_DTD_nodes_rT_80521.t .............. ok
perl5.36.0-XML-LibXML> t/48_RH5_double_free_rt83779.t ..................... skipped: Test::LeakTrace is required.
perl5.36.0-XML-LibXML> t/48_rt123379_setNamespace.t ....................... ok
perl5.36.0-XML-LibXML> t/48_rt55000.t ..................................... ok
perl5.36.0-XML-LibXML> t/48_rt93429_recover_2_in_html_parsing.t ........... ok
perl5.36.0-XML-LibXML> t/48_SAX_Builder_rt_91433.t ........................ ok
perl5.36.0-XML-LibXML> t/48importing_nodes_IDs_rt_69520.t ................. ok
perl5.36.0-XML-LibXML> t/49_load_html.t ................................... ok
perl5.36.0-XML-LibXML> t/49callbacks_returning_undef.t .................... skipped: URI::file is not available.
perl5.36.0-XML-LibXML> t/49global_extent.t ................................ ok
perl5.36.0-XML-LibXML> t/50devel.t ........................................ ok
perl5.36.0-XML-LibXML> t/51_parse_html_string_rt87089.t ................... ok
perl5.36.0-XML-LibXML> t/60error_prev_chain.t ............................. ok
perl5.36.0-XML-LibXML> t/60struct_error.t ................................. ok
perl5.36.0-XML-LibXML> t/61error.t ........................................ ok
perl5.36.0-XML-LibXML> t/62overload.t ..................................... ok
perl5.36.0-XML-LibXML> t/71overloads.t .................................... ok
perl5.36.0-XML-LibXML> t/72destruction.t .................................. ok
perl5.36.0-XML-LibXML> t/80registryleak.t ................................. ok
perl5.36.0-XML-LibXML> t/90shared_clone_failed_rt_91800.t ................. skipped: optional (set THREAD_TEST=1 to run these tests)
perl5.36.0-XML-LibXML> t/90stack.t ........................................ ok
perl5.36.0-XML-LibXML> t/90threads.t ...................................... skipped: optional (set THREAD_TEST=1 to run these tests)
perl5.36.0-XML-LibXML> t/91unique_key.t ................................... ok
perl5.36.0-XML-LibXML> t/cpan-changes.t ................................... skipped: These tests are for authors only!
perl5.36.0-XML-LibXML> t/pod-files-presence.t ............................. skipped: only for AUTHORS
perl5.36.0-XML-LibXML> t/pod.t ............................................ skipped: These tests are for authors only!
perl5.36.0-XML-LibXML> t/release-kwalitee.t ............................... skipped: These tests are for authors only!
perl5.36.0-XML-LibXML> t/style-trailing-space.t ........................... skipped: These tests are for authors only!
perl5.36.0-XML-LibXML> Test Summary Report
perl5.36.0-XML-LibXML> -------------------
perl5.36.0-XML-LibXML> t/35huge_mode.t                                  (Wstat: 512 (exited 2) Tests: 5 Failed: 2)
perl5.36.0-XML-LibXML>   Failed tests:  2-3
perl5.36.0-XML-LibXML>   Non-zero exit status: 2
perl5.36.0-XML-LibXML> Files=76, Tests=2535, 18 wallclock secs ( 0.52 usr  0.17 sys + 13.04 cusr  4.50 csys = 18.23 CPU)
perl5.36.0-XML-LibXML> Result: FAIL
perl5.36.0-XML-LibXML> Failed 1/76 test programs. 2/2535 subtests failed.
perl5.36.0-XML-LibXML> make: *** [Makefile:1326: test_dynamic] Error 255
error: build of '/nix/store/zd35rx9ii6n3l85dq6yly48l1gbpcp9y-perl5.36.0-XML-LibXML-2.0207.drv' on 'ssh://root@192.168.22.102' failed: builder for '/nix/store/zd35rx9ii6n3l85dq6yly48l1gbpcp9y-perl5.36.0-XML-LibXML-2.0207.drv' failed with exit code 2
error: builder for '/nix/store/zd35rx9ii6n3l85dq6yly48l1gbpcp9y-perl5.36.0-XML-LibXML-2.0207.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/35huge_mode.t                                  (Wstat: 512 (exited 2) Tests: 5 Failed: 2)
       >   Failed tests:  2-3
       >   Non-zero exit status: 2
       > Files=76, Tests=2535, 18 wallclock secs ( 0.52 usr  0.17 sys + 13.04 cusr  4.50 csys = 18.23 CPU)
       > Result: FAIL
       > Failed 1/76 test programs. 2/2535 subtests failed.
       > make: *** [Makefile:1326: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/zd35rx9ii6n3l85dq6yly48l1gbpcp9y-perl5.36.0-XML-LibXML-2.0207.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243214

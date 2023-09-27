From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice-fresh: 7.5.4.1 -> 7.6.2.1
Date: Wed, 27 Sep 2023 18:44:34 +0000
Message-ID: <257688.c1737907618@nixpkgs.nixlore.dev>
In-Reply-To: <257688@nixpkgs.nixlore.dev>
References: <257688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257688#issuecomment-1737907618
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. tests currently fail:
```
libreoffice> testFormulaParseReference::TestBody finished in: 3ms                                                                                                                     
libreoffice> [_RUN_____] testFormulaCreateStringFromTokens::TestBody                                                                                                                  
libreoffice> testFormulaCreateStringFromTokens::TestBody finished in: 4ms                                                                                                             
libreoffice> ucalc_formula.cxx:1650:Assertion                                                                                                                                         
libreoffice> Test name: testFormulaRefUpdate::TestBody                                                                                                                                
libreoffice> equality assertion failed                                                                                                                                                
libreoffice> - Expected: =SUM(D2:E3)                                                                                                                                                  
libreoffice> - Actual  : =SUM(B2:E3)                                                                                                                                                  
libreoffice> - Wrong formula in A6.                                                                                                                                                   
libreoffice>                                                                                                                                                                          
libreoffice> Failures !!!                                                                                                                                                             
libreoffice> Run: 54   Failure total: 1   Failures: 1   Errors: 0                                                                                                                     
libreoffice>                                                                                                                                                                          
libreoffice> Error: a unit test failed, please do one of:                                                                                                                             
libreoffice>                                                                                                                                                                          
libreoffice> make CppunitTest_sc_ucalc_formula CPPUNITTRACE="gdb --args"                                                                                                              
libreoffice>     # for interactive debugging on Linux                                                                                                                                 
libreoffice> make CppunitTest_sc_ucalc_formula VALGRIND=memcheck                                                                                                                      
libreoffice>     # for memory checking                                                                                                                                                
libreoffice> make CppunitTest_sc_ucalc_formula DEBUGCPPUNIT=TRUE                                                                                                                      
libreoffice>     # for exception catching                                                                                                                                             
libreoffice>                                                                                                                                                                          
libreoffice> You can limit the execution to just one particular test by:                                                                                                              
libreoffice>                                                                                                                                                                          
libreoffice> make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...                                                                                                            
libreoffice>                                                                                                                                                                          
libreoffice> make[1]: *** [/build/libreoffice-7.6.2.1/solenv/gbuild/CppunitTest.mk:128: /build/libreoffice-7.6.2.1/workdir/CppunitTest/sc_ucalc_formula.test] Error 1                 
libreoffice> make[1]: *** Waiting for unfinished jobs....                                                                                                                             
libreoffice> make: *** [Makefile:291: build] Error 2                                                                                                                                  
```

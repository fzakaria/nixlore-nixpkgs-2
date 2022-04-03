From: "anandsuresh" <anandsuresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raiden: v3.0.1
Date: Sun, 03 Apr 2022 20:58:58 +0000
Message-ID: <166987.c1086948076@nixpkgs.nixlore.dev>
In-Reply-To: <166987@nixpkgs.nixlore.dev>
References: <166987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166987#issuecomment-1086948076
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an issue compiling `solc` on darwin broke the evaluation. But somehow the underlying GitHub check still passed, so this may either be bad or expected behavior.

Attn: `solc` maintainers @dbrock @akru @lionello @sifmelcara. Noticed this when running this build locally, and can reproduce it on CI. You assistance would be greatly appreciated.

The following is the error from the [failed evaluation](https://logs.nix.ci/?attempt_id=9992cc27-d80c-44a9-bb69-eb24e3e1ca31&key=nixos%2Fnixpkgs.166987).

```
Undefined symbols for architecture x86_64:
  "__ZN5boost15program_options11to_internalERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE", referenced from:
      __ZN5boost15program_options25basic_command_line_parserIcEC1EiPKPKc in SourceUpgrade.cpp.o
  "__ZN5boost15program_options19options_descriptionC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEjj", referenced from:
      __ZN8solidity5tools13SourceUpgrade14parseArgumentsEiPPc in SourceUpgrade.cpp.o
  "__ZN5boost15program_options20invalid_option_valueC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE", referenced from:
      __ZN5boost15program_options8validateINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEEvRNS_3anyERKSt6vectorINS3_IT0_S4_ISB_ESaISB_EEESaISE_EEPSA_IT_SaISJ_EEi in SourceUpgrade.cpp.o
  "__ZN5boost15program_options3argB5cxx11E", referenced from:
      __ZNK5boost15program_options11typed_valueINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcE4nameEv in SourceUpgrade.cpp.o
      __ZNK5boost15program_options11typed_valueISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS8_EEcE4nameEv in SourceUpgrade.cpp.o
  "__ZN5boost15program_options6detail7cmdlineC2ERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS9_EE", referenced from:
      __ZN5boost15program_options25basic_command_line_parserIcEC1EiPKPKc in SourceUpgrade.cpp.o
  "__ZN5boost15program_options8validateERNS_3anyERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS9_EEPS9_i", referenced from:
      __ZNK5boost15program_options11typed_valueINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcE6xparseERNS_3anyERKSt6vectorIS7_SaIS7_EE in SourceUpgrade.cpp.o
      __ZN5boost15program_options8validateINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEEvRNS_3anyERKSt6vectorINS3_IT0_S4_ISB_ESaISB_EEESaISE_EEPSA_IT_SaISJ_EEi in SourceUpgrade.cpp.o
  "__ZN5boost15program_optionslsERSoRKNS0_19options_descriptionE", referenced from:
      __ZN8solidity5tools13SourceUpgrade14parseArgumentsEiPPc in SourceUpgrade.cpp.o
  "__ZNK5boost15program_options22abstract_variables_mapixERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE", referenced from:
      __ZN8solidity5tools13SourceUpgrade14readInputFilesEv in SourceUpgrade.cpp.o
      __ZN8solidity5tools13SourceUpgrade14parseArgumentsEiPPc in SourceUpgrade.cpp.o
  "__ZNK5boost15program_options22error_with_option_name23substitute_placeholdersERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE", referenced from:
      __ZTVN5boost16exception_detail19error_info_injectorINS_15program_options20invalid_option_valueEEE in SourceUpgrade.cpp.o
      __ZTVN5boost16exception_detail10clone_implINS0_19error_info_injectorINS_15program_options20invalid_option_valueEEEEE in SourceUpgrade.cpp.o
      __ZTCN5boost10wrapexceptINS_15program_options20invalid_option_valueEEE0_NS_16exception_detail10clone_implINS4_19error_info_injectorIS2_EEEE in SourceUpgrade.cpp.o
      __ZTVN5boost10wrapexceptINS_15program_options20invalid_option_valueEEE in SourceUpgrade.cpp.o
      __ZTVN5boost15program_options16validation_errorE in SourceUpgrade.cpp.o
      __ZTVN5boost15program_options20invalid_option_valueE in SourceUpgrade.cpp.o
  "__ZNK5boost15program_options29value_semantic_codecvt_helperIcE5parseERNS_3anyERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaISB_EEb", referenced from:
      __ZTVN5boost15program_options11typed_valueINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEE in SourceUpgrade.cpp.o
      __ZTVN5boost15program_options11typed_valueISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS8_EEcEE in SourceUpgrade.cpp.o
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
make[2]: *** [tools/CMakeFiles/solidity-upgrade.dir/build.make:189: tools/solidity-upgrade] Error 1
make[1]: *** [CMakeFiles/Makefile2:696: tools/CMakeFiles/solidity-upgrade.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
builder for '/nix/store/xy88vn60x0xhyl1azvbbwai9cywh89yz-solc-0.8.13.drv' failed with exit code 2
cannot build derivation '/nix/store/p5mhrfa6j8mlczqqyydk5mwv3yn7yn6l-raiden-3.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p5mhrfa6j8mlczqqyydk5mwv3yn7yn6l-raiden-3.0.1.drv' failed
```

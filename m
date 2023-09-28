From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 07:14:52 +0000
Message-ID: <256884.c1738606102@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1738606102
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, darwin is unixy in practice. Defining that define makes some stuff compile.
Now, with gccStdenv it fails on `-Wl,-z,stack-size=8388608` - the available `ld` does not like it. This can be patched to `-Wl,-stack_size,0x800000` on darwin.
The last issue then is:
```
Undefined symbols for architecture arm64:
  "__ZN3fmt3v107vformatB5cxx11ENS0_17basic_string_viewIcEENS0_17basic_format_argsINS0_20basic_format_contextINS0_8appenderEcEEEE", referenced from:
      __ZN6Logger3LogIJNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcEEEv8LogLevelRKS6_DpOT_ in file_locking.o
      __ZN8LockFile7AcquireERKNSt10filesystem7__cxx114pathEb in file_locking.o
      __ZN6Logger3LogIJNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcEEEv8LogLevelRKS6_DpOT_ in tmp_dir.o
      __ZN6TmpDir6CreateERKNSt10filesystem7__cxx114pathERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE in tmp_dir.o
      __ZNSt17_Function_handlerIFvRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEZNK9BuildMaps4Base11FieldReader23ReadEntityAliasesObjectES7_EUlS7_E_E9_M_invokeERKSt9_Any_dataS7_ in expression_map.o
      __ZNSt17_Function_handlerIFvRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEbEZZN9BuildMaps4Base19CreateExpressionMapERKN3gsl8not_nullIP16AsyncMapConsumerINSA_10ModuleNameEN8nlohmann16json_abi_v3_11_210basic_jsonISt3mapSt6vectorS5_bxydSaNSG_14adl_serializerESJ_IhSaIhEEEE8AsyncMapISE_SN_EEEEmENKUlT_T0_T1_T2_RKT3_E_clINSC_IP10TaskSystemEESt10shared_ptrISt8functionIFvOS17_INSA_18ExpressionFunctionEEEEES17_IS18_IS8_EES17_IS18_IFvRKSJ_INSA_10EntityNameESaIS1H_EES18_IFvRKSJ_IPKS1A_SaIS1N_EEEES1G_EEES1H_EEDaSV_SW_SX_SY_S11_EUlSV_SW_E0_E9_M_invokeERKSt9_Any_dataS7_Ob in expression_map.o
      __ZN9BuildMaps4Base23ParseEntityNameRelativeIN8nlohmann16json_abi_v3_11_210basic_jsonISt3mapSt6vectorNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEbxydSaNS3_14adl_serializerES6_IhSaIhEEEEEESt8optionalINS0_10EntityNameEERKT_mRKSI_SH_ISt8functionIFvRKSC_EEE in expression_map.o
      ...
  "__ZNK3fmt3v106detail10locale_ref3getISt6localeEET_v", referenced from:
      __ZN3fmt3v106detail12format_valueIcN8nlohmann16json_abi_v3_11_210basic_jsonISt3mapSt6vectorNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEbxydSaNS4_14adl_serializerES7_IhSaIhEEEEEEvRNS1_6bufferIT_EERKT0_NS1_10locale_refE in main.o
      __ZNK3fmt3v109formatterI2tmcvE9do_formatINS0_20basic_format_contextINS0_8appenderEcEENSt6chrono8durationIxSt5ratioILl1ELl1EEEEEEDTcldtfp0_3outEERKS2_RT_PKT0_ in main.o
ld: symbol(s) not found for architecture arm64
```
So something unexpectedly missing in c++ libs... Checking what I can find...

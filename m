From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.tensorflow` build failure on x86_64-linux as of `8a8c18b3`
Date: Fri, 05 Aug 2022 17:43:55 +0000
Message-ID: <185273.c1206695554@nixpkgs.nixlore.dev>
In-Reply-To: <185273@nixpkgs.nixlore.dev>
References: <185273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185273#issuecomment-1206695554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./tensorflow/lite/schema/schema_generated.h:3406:32: error: no matching function for call to 'tflite::QuantizationParameters::VerifyField<uint8_t>(flatbuffers::Verifier&, tflite::QuantizationParameters::FlatBuffersVTableOffset) const'
 3406 |            VerifyField<uint8_t>(verifier, VT_DETAILS_TYPE) &&
      |            ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/flatbuffer_builder.h:31,
                 from /nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/flatbuffers.h:27,
                 from ./tensorflow/lite/schema/schema_conversion_utils.h:18,
                 from tensorflow/lite/schema/schema_conversion_utils.cc:15:
/nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/table.h:115:8: note: candidate: 'bool flatbuffers::Table::VerifyField(const flatbuffers::Verifier&, flatbuffers::voffset_t, size_t) const [with T = unsigned char; flatbuffers::voffset_t = short unsigned int; size_t = long unsigned int]'
  115 |   bool VerifyField(const Verifier &verifier, voffset_t field,
      |        ^~~~~~~~~~~
/nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/table.h:115:8: note:   candidate expects 3 arguments, 2 provided
In file included from ./tensorflow/lite/schema/schema_conversion_utils.h:19,
                 from tensorflow/lite/schema/schema_conversion_utils.cc:15:
./tensorflow/lite/schema/schema_generated.h:3409:32: error: no matching function for call to 'tflite::QuantizationParameters::VerifyField<int32_t>(flatbuffers::Verifier&, tflite::QuantizationParameters::FlatBuffersVTableOffset) const'
 3409 |            VerifyField<int32_t>(verifier, VT_QUANTIZED_DIMENSION) &&
      |            ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/flatbuffer_builder.h:31,
                 from /nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/flatbuffers.h:27,
                 from ./tensorflow/lite/schema/schema_conversion_utils.h:18,
                 from tensorflow/lite/schema/schema_conversion_utils.cc:15:
/nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/table.h:115:8: note: candidate: 'bool flatbuffers::Table::VerifyField(const flatbuffers::Verifier&, flatbuffers::voffset_t, size_t) const [with T = int; flatbuffers::voffset_t = short unsigned int; size_t = long unsigned int]'
  115 |   bool VerifyField(const Verifier &verifier, voffset_t field,
      |        ^~~~~~~~~~~
/nix/store/v7374h4362440cz6b3brx28lffm3dbkw-flatbuffers-2.0.6/include/flatbuffers/table.h:115:8: note:   candidate expects 3 arguments, 2 provided
In file included from ./tensorflow/lite/schema/schema_conversion_utils.h:19,
                 from tensorflow/lite/schema/schema_conversion_utils.cc:15:                 
```

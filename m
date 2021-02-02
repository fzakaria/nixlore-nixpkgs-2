From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: Init at 8.0
Date: Tue, 02 Feb 2021 08:58:51 +0000
Message-ID: <108999.rc568427831@nixpkgs.nixlore.dev>
In-Reply-To: <108999.rc554781670@nixpkgs.nixlore.dev>
References: <108999@nixpkgs.nixlore.dev> <108999.rc554781670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108999#discussion_r568427831
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardviewer/default.nix b/pkgs/applications/science/electronics/openboardviewer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src_wgl = fetchurl {
> +    url = "https://raw.githubusercontent.com/KhronosGroup/OpenGL-Registry/e82287b71f66a88194f4a39e35fdac83dbf72707/xml/wgl.xml";
> +    sha256 = "4f36192884ce3e95b3a27d4ae1763fa57aba677fd31b421f8c496140f17538b6";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    (SDL2.override { withStatic = true; }).dev
> +    gnumake cmake python3Full pkg-config zlib

At the moment, I am not able to build it anymore. I am getting the same errors as when I moved these packages to nativeBuildInputs. I will try to investigate that further.

```
/build/source/src/openboardview/FileFormats/BRDFile.cpp:216:37: error: expected unqualified-id before '&' token
  216 |    } catch (const std::out_of_range &e) {
      |                                     ^
/build/source/src/openboardview/FileFormats/BRDFile.cpp:216:36: error: expected ')' before '&' token
  216 |    } catch (const std::out_of_range &e) {
      |            ~                       ^~
      |                                    )
/build/source/src/openboardview/FileFormats/BRDFile.cpp:216:37: error: expected '{' before '&' token
  216 |    } catch (const std::out_of_range &e) {
      |                                     ^
/build/source/src/openboardview/FileFormats/BRDFile.cpp:216:38: error: 'e' was not declared in this scope
  216 |    } catch (const std::out_of_range &e) {
```

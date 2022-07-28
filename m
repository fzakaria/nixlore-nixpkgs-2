From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Thu, 28 Jul 2022 14:56:51 +0000
Message-ID: <183005.c1198262108@nixpkgs.nixlore.dev>
In-Reply-To: <183005@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#issuecomment-1198262108
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Boost is part of the public interface, it should be part of `buildInputs`.
>
> ```shell
> [nix-shell:~/.cache/nixpkgs-review/pr-183005]$ rg boost results/ciftilib/include/
> results/ciftilib/include/CiftiLib/Common/BinaryFile.h
> 31:#include "boost/shared_ptr.hpp"
> 82:        boost::shared_ptr<ImplInterface> m_impl;
> 
> results/ciftilib/include/CiftiLib/CiftiFile.h
> 37:#include "boost/shared_ptr.hpp"
> 129:        boost::shared_ptr<WriteImplInterface> m_writingImpl;//this will be equal to m_readingImpl when non-null
> 130:        boost::shared_ptr<ReadImplInterface> m_readingImpl;
> 
> results/ciftilib/include/CiftiLib/Cifti/CiftiXML.h
> 41:#include "boost/shared_ptr.hpp"
> 102:        std::vector<boost::shared_ptr<CiftiMappingType> > m_indexMaps;
> 
> results/ciftilib/include/CiftiLib/Nifti/NiftiHeader.h
> 36:#include "boost/shared_ptr.hpp"
> 50:        std::vector<boost::shared_ptr<NiftiExtension> > m_extensions;//allow direct access to the extensions
> ```
Good catch, thanks.  Fixed.
